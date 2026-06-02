#Java
## Interfaces
**Why do we use interfaces?**
We use interface to build loosely-coupled, extensible and testable applications.

**What is tightly-coupled code?**
Tightly-coupled code is code that is hard to change because there is a strong dependency between the entities (eg classes) in the code. Changing one class may result in several cascading, breaking changes in the code.

**Is this code loosely or tightly coupled and why?**
~~~java
public interface TaxCalculator
{}
public class TaxCalculator2018 implements TaxCalculator
{}
public class TaxReport {
    private TaxCalculator calculator;
    public TaxReport() {
        calculator = new TaxCalculator2018();
    }
}
~~~
Even though the type of the **calculator** field in **TaxReport** is an interface, we're initializing this field to an instance of **TaxCalculator2018** in the constructor. So, **TaxReport** is tightly coupled to **TaxCalculator2018**, which is an implementation, not an interface.

**What is dependency injection?**
Dependency injection refers to passing or injecting dependencies of a class.

**What are the various types of dependency injection?**
We can inject dependencies via constructors, setters and regular methods.

**What is the Interface Segregation Principle (ISP)?**
The Interface Segregation Principle (ISP) suggests that we should segregate or divide big, fat interfaces into smaller ones, each focusing on a single responsibility or capability. Smaller interfaces are less likely to change. Changes to one capability, will only affect a single interface and fewer classes that depend on that interface.

**Why shouldn't we declare fields, static or private methods in interfaces?**
Fields, static and private methods are all about implementation. Interfaces are contracts and should not have any implementation.

**What are the similarities and differences between interfaces and abstract classes?**
Both are abstract concepts and we cannot instantiate them. Interfaces are contracts and should only have method declarations. Abstract classes are partially-implemented classes. We use them to share some common code across their derivates. The new features in Java allow writing code and logic in interfaces but this is a bad practice and should be avoided.

**Should we extract an interface from every class? Why?**
Blindly extracting interfaces doesn't solve any problems nor is it consiered a best practice. If you extract an interface from every single class, you'll end up with an explosion of interfaces that don't necessarily add any values. You should use interfaces in situations wher you want to decouple aclass from its dependencies so you can swap these dependencies. This allows building applications that are extensible and testable.