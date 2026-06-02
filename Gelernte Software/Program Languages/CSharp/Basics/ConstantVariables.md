#CSharp 
Normale Variablen schreibt man mit einem "const" davor, um diese als Konstante zu deklarieren.
~~~c#
const int abc = 5
~~~
Um eine Konstante aber als einen Typ zu definieren, welcher komplexer als ein Primitive Type ist, schreibt man diese so:
~~~c#
private readonly Object object1 = new 
{
	text = "abc",
	number = 5
};
~~~
