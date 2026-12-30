//
//  PreviewUtilities
//  Created by Maic Lopez Saenz.
//


/// Customization that can be applied to an instance of type `Configuration`.
///
/// Traits encapsulate modifications that can be applied to a configuration instance. A sequence of
/// traits can be used to initialize and configure a new instance, or can be applied to an existing
/// one to modify its state.
///
/// Multiple traits are applied to an instance in order, with each trait updating the configuration
/// state resulting of previously applied traits. If multiple traits modify the same configuration
/// properties, the last one applied may overwrite former traits.
///
/// Traits are usually defined as static members of `ConfigurationTrait` constrained to a given
/// `Configuration` type:
///
/// ```swift
/// extension ConfigurationTrait where Configuration == SomeConfiguration {
///     static let hidden: Self = .modifier(VisibilityModifier(isVisible: false))
/// }
/// ```
///  
/// For example, a function receiving a variadic parameter of traits can use the available static
/// members as building blocks to produce a custom configuration instance:
///
/// ```swift
/// func configure(traits: ConfigurationTrait<SomeConfiguration>...) { /* ... */ }
/// configure(traits: .hidden)
/// ```
public enum ConfigurationTrait<Configuration>: Sendable {

    /// Applies the associated mutating closure.
    case mutate(@Sendable (inout Configuration) -> Void)

    /// Applies the associated modifier.
    case modifier(any ConfigurationModifier<Configuration>)

    /// Applies the associated traits.
    ///
    /// The contained traits are applied in order, with each trait updating the resulting instance
    /// of previously applied traits.
    case traits([ConfigurationTrait<Configuration>])


    /// Applies `self` to the given configuration instance.
    /// - Parameter configuration: The configuration instance to customize.
    public func apply(to configuration: inout Configuration) {
        switch self {
        case .modifier(let modifier):
            modifier.modify(configuration: &configuration)
        case .mutate(let closure):
            closure(&configuration)
        case .traits(let traits):
            for trait in traits {
                trait.apply(to: &configuration)
            }
        }
    }

}


extension ConfigurationTrait: ExpressibleByArrayLiteral {

    /// Creates a trait that contains a collection of traits.
    /// - Parameter elements: The collection of traits to apply.
    public init(arrayLiteral elements: Self...) {
        self = .traits(elements)
    }

}


// MARK: - Modifier


/// Modification to a configuration instance.
///
/// Modifier instances apply a modification to an instance of type `Configuration`.
///
/// ``ConfigurationTrait`` can use modifiers as building blocks for customizing a configuration
/// instance.
///
/// - Note: Usually a modifier can be created for each customizable property of a configuration.
///     These modifiers should be defined along the configuration implementation, or in a container
///     type to group them together. It is not advised to place the modifier implementation in a
///     ``ConfigurationTrait`` extension, as the type names may conflict easily with modifiers of
///     other types.
public protocol ConfigurationModifier<Configuration>: Sendable {

    /// The type to modify.
    associatedtype Configuration
    
    /// Modifies a given configuration instance.
    /// - Parameter configuration: The configuration to customize.
    func modify(configuration: inout Configuration)

}


// MARK: - TraitConfigurable


/// A configuration that can modified by applying `ConfigurationTrait` instances.
///
/// Conforming to this protocol extends the type with a default implementation of ``apply(traits:)``
/// to apply a collection of ``ConfigurationTrait`` to itself.
public protocol TraitConfigurable {}
extension TraitConfigurable {

    /// Applies a collection of traits to `self`.
    /// - Parameter traits: A collection of traits to apply.
    public mutating func apply(traits: [ConfigurationTrait<Self>]) {
        for trait in traits {
            trait.apply(to: &self)
        }
    }

}


// MARK: - TraitInitializable


/// A configuration that can be built by applying `ConfigurationTrait` instances to a
/// default instance.
///
/// Conforming to this protocol requires a initializer without parameters, which is considered the
/// default configuration. The type is extended with ``init(traits:)`` to initialize an instance
/// from the default configuration applying the given traits.
public protocol TraitInitializable: TraitConfigurable {

    /// Creates a default configuration instance.
    init()

}


extension TraitInitializable {

    /// Creates a configuration by applying the given traits to a default instance.
    ///
    /// The traits are applied in order, with each trait updating the resulting instance of
    /// previously applied traits.
    public init(traits: [ConfigurationTrait<Self>]) {
        self.init()
        self.apply(traits: traits)
    }

}
