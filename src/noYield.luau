local function noYield(callback)
	local ok, message
	local finished = false
	local thread = task.spawn(function()
		ok, message = pcall(callback)
		finished = true
	end)

	if not finished then
		task.cancel(thread)
		error("thread is not yieldable", 0)
	end

	if not ok then
		error(message, 0)
	end
end

return noYield
