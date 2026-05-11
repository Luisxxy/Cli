defmodule AgendaCli.Store do
  @file_path "store.json"
   def load do
     if File.exists?(@file_path) do
       @file_path
       |> File.read!()
       |> Jason.decode!(keys: :atoms)
     else
       []
     end
   end

   def save(contacts) do
     json_data = Jason.encode!(contacts, pretty: true)
     File.write!(@file_path, json_data)
   end
end
