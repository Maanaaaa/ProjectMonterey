-- used only by key system
local tweenService = game:GetService('TweenService')
local tweens = {
    tweens = {}
}

local function addStroke(obj, color, thickness, zindex, transparency, enabled)
	if not obj then return end
	local stroke = Instance.new('UIStroke', obj)
	stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	stroke.Color = color
	stroke.Thickness = thickness or 1
	stroke.ZIndex = zindex  or 1
	stroke.Transparency = transparency or 0
	stroke.Enabled = enabled or true

	return stroke
end

function tweens.hoverEffect(obj, originalGoal, newGoal)
    local data = {
        tween = nil,
        connections = {}
    }

    tweens.tweens[obj] = data
    local tween
    if typeof(originalGoal) == 'table' then
        for property, value in next, originalGoal do
            obj[property] = value
        end
    else
        obj.BackgroundColor3 = originalGoal
    end

    function data.start()
        table.insert(data.connections, obj.MouseEnter:Connect(function()
            if tween then tween:Cancel() end
            tween = tweenService:Create(obj, TweenInfo.new(0.2), typeof(newGoal) == 'table' and newGoal or {BackgroundColor3 = newGoal}):Play()
        end))
        table.insert(data.connections, obj.MouseLeave:Connect(function()
            if tween then tween:Cancel() end
            tween = tweenService:Create(obj, TweenInfo.new(0.2), typeof(originalGoal) == 'table' and originalGoal or {BackgroundColor3 = originalGoal}):Play()
        end))
    end

    data.start()

    function data.stop()
        for _, v in next, data.connections do
            v:Disconnect()
        end

        data.connections = {}
        if tween then tween:Cancel() end
    end

    function data.remove()
        for _, v in next, data.connections do
            v:Disconnect()
        end

        tweens.tweens[obj] = nil
    end

    return data
end

function tweens.inputEffect(obj, originalGoal, newGoal, hoverData)
    local data = {
        tween = nil,
        connections = {}
    }

    tweens.tweens[obj] = data
    local tween
    if typeof(originalGoal) == 'table' then
        for property, value in next, originalGoal do
            obj[property] = value
        end
    else
        obj.BackgroundColor3 = originalGoal
    end

    function data.start()
        table.insert(data.connections, obj.Focused:Connect(function()
            if hoverData then hoverData.stop() end
            if tween then tween:Cancel() end

            tween = tweenService:Create(obj, TweenInfo.new(0.2), typeof(newGoal) == 'table' and newGoal or {BackgroundColor3 = newGoal}):Play()
        end))
        table.insert(data.connections, obj.FocusLost:Connect(function()
            if hoverData then hoverData.start() end
            if tween then tween:Cancel() end

            tween = tweenService:Create(obj, TweenInfo.new(0.2), typeof(originalGoal) == 'table' and originalGoal or {BackgroundColor3 = originalGoal}):Play()
        end))
    end

    data.start()

    function data.stop()
        for _, v in next, data.connections do
            v:Disconnect()
        end

        data.connections = {}
        if tween then tween:Cancel() end
    end

    function data.remove()
        for _, v in next, data.connections do
            v:Disconnect()
        end

        tweens.tweens[obj] = nil
    end

    return data
end

function tweens.hoverAndInputEffect(obj, originalGoal, hoverGoal, inputGoal)
    local data = {
        tween = nil,
        connections = {}
    }

    tweens.tweens[obj] = data
    local tween, focused = nil, false
    if typeof(originalGoal) == 'table' then
        for property, value in next, originalGoal do
            obj[property] = value
        end
    else
        obj.BackgroundColor3 = originalGoal
    end

    table.insert(data.connections, obj.MouseEnter:Connect(function()
        if focused then return end
        if tween then tween:Cancel() end

        tween = tweenService:Create(obj, TweenInfo.new(0.2), typeof(hoverGoal) == 'table' and hoverGoal or {BackgroundColor3 = hoverGoal}):Play()
    end))
    table.insert(data.connections, obj.MouseLeave:Connect(function()
        if focused then return end
        if tween then tween:Cancel() end

        tween = tweenService:Create(obj, TweenInfo.new(0.2), typeof(originalGoal) == 'table' and originalGoal or {BackgroundColor3 = originalGoal}):Play()
    end))
    table.insert(data.connections, obj.Focused:Connect(function()
        focused = true
        if tween then tween:Cancel() end

        tween = tweenService:Create(obj, TweenInfo.new(0.2), typeof(inputGoal) == 'table' and inputGoal or {BackgroundColor3 = inputGoal}):Play()
    end))
    table.insert(data.connections, obj.FocusLost:Connect(function()
        focused = false
        if tween then tween:Cancel() end

        tween = tweenService:Create(obj, TweenInfo.new(0.2), typeof(originalGoal) == 'table' and originalGoal or {BackgroundColor3 = originalGoal}):Play()
    end))

    function data.remove()
        for _, v in next, data.connections do
            v:Disconnect()
        end

        tweens.tweens[obj] = nil
    end

    return data
end

function tweens.hoverStrokeEffect(obj, originalGoal, hoverGoal)
    local data = {
        tween = nil,
        connections = {}
    }

    tweens.tweens[obj] = data
    local tween
    local uiStroke = data.uiStroke or addStroke(obj, typeof(originalGoal) == 'table' and originalGoal.Color or originalGoal)
    data.uiStroke = uiStroke

    if typeof(originalGoal) == 'table' then
        for property, value in next, originalGoal do
            uiStroke[property] = value
        end
    else
        uiStroke.Color = originalGoal
    end

    table.insert(data.connections, obj.MouseEnter:Connect(function()
        if tween then tween:Cancel() end

        tween = tweenService:Create(uiStroke, TweenInfo.new(0.2), typeof(hoverGoal) == 'table' and hoverGoal or {Color = hoverGoal}):Play()
    end))
    table.insert(data.connections, obj.MouseLeave:Connect(function()
        if tween then tween:Cancel() end

        tween = tweenService:Create(uiStroke, TweenInfo.new(0.2), typeof(originalGoal) == 'table' and originalGoal or {Color = originalGoal}):Play()
    end))

    function data.remove()
        for _, v in next, data.connections do
            v:Disconnect()
        end

        uiStroke:Destroy()
        tweens.tweens[obj] = nil
    end

    return data
end

function tweens.inputStrokeEffect(obj, originalGoal, inputGoal)
    local data = {
        tween = nil,
        connections = {}
    }
    tweens.tweens[obj] = data
    local tween
    local uiStroke = data.uiStroke or addStroke(obj, typeof(originalGoal) == 'table' and originalGoal.Color or originalGoal)
    data.uiStroke = uiStroke
    if typeof(originalGoal) == 'table' then
        for property, value in next, originalGoal do
            uiStroke[property] = value
        end
    else
        uiStroke.Color = originalGoal
    end
    table.insert(data.connections, obj.Focused:Connect(function()
        if tween then tween:Cancel() end
        tween = tweenService:Create(uiStroke, TweenInfo.new(0.2), typeof(inputGoal) == 'table' and inputGoal.Color or {Color = inputGoal}):Play()
    end))
    table.insert(data.connections, obj.FocusLost:Connect(function()
        if tween then tween:Cancel() end
        tween = tweenService:Create(uiStroke, TweenInfo.new(0.2), typeof(originalGoal) == 'table' and originalGoal or {Color = originalGoal}):Play()
    end))

    function data.remove()
        for _, v in next, data.connections do
            v:Disconnect()
        end
        uiStroke:Destroy()
        tweens.tweens[obj] = nil
    end
    return data
end

function tweens.hoverAndInputStrokeEffect(obj, originalGoal, hoverGoal, inputGoal)
    local data = {
        tween = nil,
        connections = {}
    }

    tweens.tweens[obj] = data
    local tween, focused = nil, false
    local uiStroke = data.uiStroke or addStroke(obj, typeof(originalGoal) == 'table' and originalGoal.Color or originalGoal)
    data.uiStroke = uiStroke
    if typeof(originalGoal) == 'table' then
        for property, value in next, originalGoal do
            uiStroke[property] = value
        end
    else
        uiStroke.Color = originalGoal
    end

    table.insert(data.connections, obj.MouseEnter:Connect(function()
        if focused then return end
        if tween then tween:Cancel() end

        tween = tweenService:Create(uiStroke, TweenInfo.new(0.2), typeof(hoverGoal) == 'table' and hoverGoal or {Color = hoverGoal}):Play()
    end))
    table.insert(data.connections, obj.MouseLeave:Connect(function()
        if focused then return end
        if tween then tween:Cancel() end

        tween = tweenService:Create(uiStroke, TweenInfo.new(0.2), typeof(originalGoal) == 'table' and originalGoal or {Color = originalGoal}):Play()
    end))
    table.insert(data.connections, obj.Focused:Connect(function()
        focused = true
        if tween then tween:Cancel() end

        tween = tweenService:Create(uiStroke, TweenInfo.new(0.2), typeof(inputGoal) == 'table' and inputGoal or {Color = inputGoal}):Play()
    end))
    table.insert(data.connections, obj.FocusLost:Connect(function()
        focused = false
        if tween then tween:Cancel() end

        tween = tweenService:Create(uiStroke, TweenInfo.new(0.2), typeof(originalGoal) == 'table' and originalGoal or {Color = originalGoal}):Play()
    end))

    function data.remove()
        for _, v in next, data.connections do
            v:Disconnect()
        end

        uiStroke:Destroy()
        tweens.tweens[obj] = nil
    end

    return data
end

return tweens