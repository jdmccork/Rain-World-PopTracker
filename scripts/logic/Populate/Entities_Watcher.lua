local all_objects = {}

function get_objects_watcher(region)
    if next(all_objects) == nil then
        all_objects = TableConcat(create_objects_watcher(), all_objects)
    end
    
    local relevant_objects = {}
    for _, object in ipairs(all_objects) do
        if object.region == region then
            table.insert(relevant_objects, object)
        end
    end
    return relevant_objects
end

function create_objects_watcher()
        
    return {
       
    }

end