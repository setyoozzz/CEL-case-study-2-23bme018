# CEL-case-study-2-23bme018

This project is a simple MATLAB simulation that shows how waves spread on a surface when a small disturbance is created at one point. The idea is similar to dropping a stone in water and watching the ripples move outward. Instead of solving the wave equation using complex mathematics, the project uses a numerical method called the finite difference method to calculate the wave motion step by step over time.

In this model, the surface is divided into a grid of points, and each point represents the height or displacement of the wave at that location. At the beginning, a disturbance is introduced at the center of the grid by giving it a non-zero value. Then, at each time step, the value at every point is updated based on its neighboring points. This process continues in a loop, allowing the disturbance to spread across the surface just like a real wave.

The MATLAB code is structured in a simple way. First, it initializes the grid size, time step, and variables to store the previous, current, and next states of the wave. Then, it creates the initial disturbance at the center. After that, a loop runs over time, updating each point using nearby values. Finally, the results are displayed using a surface plot, which visually shows how the wave evolves over time.

When you run the simulation, you will see that the wave starts from the center and spreads outward. However, instead of perfectly circular ripples, the wave may appear slightly square-shaped. This happens because the simulation uses a grid, and the calculations are done along horizontal and vertical directions. The accuracy of the result depends on how fine the grid is and how small the time step is.

Overall, this project helps in understanding how waves behave and how numerical methods can be used to simulate physical systems. It is useful in areas like physics, engineering, and fluid simulations. Although the model is simple, it gives a clear idea of wave propagation and can be improved further by using better grid resolution, adding damping effects, or applying more realistic boundary conditions.
