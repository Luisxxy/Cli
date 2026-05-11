defmodule AgendaCli.Contacts do
  def create(attrs) do
    %{
      id: System.system_time(:second),
      nome: attrs[:nome] || attrs[:name],
      empresa: attrs[:empresa] || attrs[:company],
      telefone: attrs[:telefone] || attrs[:phone],
      email: attrs[:email] || attrs[:email]

    }
  end

  def add(contacts, attrs) do
    new_contact = create(attrs)
    contacts ++ [new_contact]

  end

  def delete(contacts, id) do
    Enum.reject(contacts, fn c -> c.id == id end)

  end

  def buscar_id(contacts, id) do
    Enum.find(contacts, fn c -> c.id == id end)

  end

  def editar(contacts, id, attrs) do
    Enum.map(contacts, fn c ->
      if c.id == id do
        Map.merge(c, Enum.into(attrs, %{}))
      else
        c
      end
    end)
  end

  def buscar_nome(contacts, nome) do
    search_value = String.downcase(nome)
    Enum.filter(contacts, fn contacts ->

      field_value = Map.get(contacts, :nome)
      |> String.downcase()
      String.contains?(field_value, search_value)

    end)
  end
end
