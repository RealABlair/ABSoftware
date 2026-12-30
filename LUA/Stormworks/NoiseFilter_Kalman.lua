kf = {}
dt = 1 / 60

function kalman(id, num, alpha, beta)
    if kf[id] == nil then
        kf[id] = {x = num, v = 0}
        return num
    end

    local s = kf[id]
    local x_pred = s.x + s.v * dt
    local err = num - x_pred
  
    s.x = x_pred + alpha * err
    s.v = s.v + (beta * err) / dt

    return s.x
end
