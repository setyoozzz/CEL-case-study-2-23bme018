% parameters
nx = 60; ny = 60;
nt = 250;
c = 1;
dx = 1; dy = 1;
dt = 0.1;

% Stability factor
r = c*dt/dx;

% Initialize fields
u = zeros(nx, ny);
u_old = zeros(nx, ny);
u_new = zeros(nx, ny);

% disturbance

cx = round(nx/2);
cy = round(ny/2);
u(cx, cy) = 1;       % impulse (like a dropped mass)
u_old(cx, cy) = 1;

% Time stepping
for n = 1:nt
    
    for i = 2:nx-1
        for j = 2:ny-1
            
            u_new(i,j) = 2*u(i,j) - u_old(i,j) + ...
                r^2 * (u(i+1,j) + u(i-1,j) + u(i,j+1) + u(i,j-1) - 4*u(i,j));
            
        end
    end
    
    u_old = u;
    u = u_new;
    
    % Plot
    surf(u);
    shading interp;
    colormap jet;
    zlim([-1 1]);
    
    title(['2D Wave - Single Point Disturbance (t = ', num2str(n), ')']);
    xlabel('X'); ylabel('Y'); zlabel('Amplitude');
    
    drawnow;
end
