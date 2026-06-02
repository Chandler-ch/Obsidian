#CSharp 
Um ein Interface als Variable zu referenzieren oder zu setzen, schreibt man das so:
~~~c#
Goal goal1 = new Goal();
var goal1 = new Goal();
~~~
Um dann bei diesem goal1 etwas zu verändern, schreibt man das so:
~~~c#
goal1.Text = "abc";
~~~

Es gibt aber auch die Möglichkeit, direkt in die "new Goal()"-Klammer die Werte einzugeben. Dies funktioniert so:
~~~c#
var goal1 = new Goal
{
    Text = "Ich beginne Linux zu benutzen",
    Completed = false
};
~~~