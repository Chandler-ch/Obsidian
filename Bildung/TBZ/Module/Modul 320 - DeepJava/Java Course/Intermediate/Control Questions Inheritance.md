#Java
## Inheritance
**How can we have ClassA inherit from ClassB?**
class ClassA extends ClassB

**What will be printed on the console and why?**
~~~java
var point1 = new Point(1, 2);
var point2 = new Point(1, 2);
System.out.println(point1.equals(point2));
~~~
False - even though point1 and point2 have the same coordinates, the default implementation of the **equals()** method compares objects for reference equality. These two objects are in two different locations in memory, that's why the **equals()** method returns false.

**What does hashCode() method of the Object class return?**
The **hashCode()** methods returns a numeric value that is calculated based on the address of the object in memory.

**What is a default constructor?**
A constructor without any parameters. If we don't create it, the Java compiler will automatically add one to our classes.

**How can we add a constructor to the Customer class?**
public Customer(String name) {} - 
Constructors don't have a return type, not even void.

**What is the super keyword?**
The **super** keyword is a reference to the base or parent class. We can use it to access the members (fields and methods) or call the constructors of the base class. In contrast, **this** keyword returns a reference to the current object.

**What is the difference between private and protected access modifiers?**
Members marked wih **protected** or **private** access modifiers are only accessible inside of a class. Protected members are inherited and are accessible by child (derived) classes. Private members are not.

**How accessible is a field or method if it's declared without an access modifier?**
If we omit the access modifier, the member will have the default access modifier which makes that member public in a package. In other words, that member will be public in the package but private outside of the package.

**What is method overriding? How is it different from method overloading?**
It signals the Java compiler that we're overriding a method in the base class and this helps the compiler check our code for correctnesss. It will ensure the signature of the method in the subclass matches the on declared in the base class. Also, if we remove this method from the base class, the compiler will let us know and we can remove the method in the subclass as well.

**The Customer class inherits from the Uswer class. Can we pass a Customer object to this method? Why?**
~~~java
public void print(User user) {}
~~~
Yes. We can pass an instance of any classes that inherit directly or indirectly from the User class. In this case, the customer object will get automatically upcast (meaning it'll get converted to its base type - User). If we need to work with members of the customer object in this method, we need to explicity downcast it by prefixing the object with (Customer).

**What is the usage of the instanceof operator?**
It tells us if an object is an instance of a class. We use it before casing an object to a different type to make sure we don't get a casting exception.

**What are the four principles of object-oriented programming?**
Thefour principles of object-oriented programming are:
- **Encapsulation:** bundling the data and operations on the data inside a single unit (class).
- **Abstraction:** reducing complexity by hiding unnecessary details (metaphor: the implementation detail of a remote control is hidden from us. We only work with its public interface.)
- **Inheritance:** a mechanism for reusing code.
- **Polymorphism:** a mechanism that allows an object to take many forms and behave differently. This will help us build extensible applications.

**When do we use abstract classes?**
An abstract class is a partially-implemented (half-coooked) class. We cannot instantiate them. But we use them to share some common code across their subclasses.

**Can we have an abstract class without any abstract methods?**
Yes! An abstract class does not need abstract methods. But if we mark a method as abstract, we should mark the class as abstract as well.

**When do we use final classes?**
Final classes cannot be inherited. We use them when we've made certain assumptions about a class and we want to prevent other classes extending our class and break those assumptions.

**What is the diamond problem?**
The diamond problem happens in languages that support multiple inheritance. If two classes (B,C) derive from A and are also the parents of another class (D), we see a diamond. If the top class (A) declares a method (eg toString) and its children (B and C) override this method, it's not clear which imlementation will be inherited by D.

**Does Java support multiple inheritance?**
no