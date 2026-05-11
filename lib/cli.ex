defmodule AgendaCli do
  alias AgendaCli.Contacts, as: Contacts
  alias AgendaCli.Store, as: Store

  def main(_args) do
    IO.puts("Bem vindo ao CLI de Contatos!")
    contacts = Store.load()
    loop(contacts)
  end

  defp loop(contacts) do
    input = IO.gets("Digite um comando (add, delete, edit, search, list, show, exit): ")
    |> String.trim()

    case parse_command(input) do
      {:add, attrs} ->
        new_contacts = Contacts.add(contacts, attrs)
        Store.save(new_contacts)
        IO.puts("Contato adicionado com sucesso!")
        loop(new_contacts)

      {:list} ->
        display_contacts(contacts)
        loop(contacts)

      {:show, id} ->
        case Contacts.buscar_id(contacts, id) do
          nil -> IO.puts("Contato não encontrado.")
          contact -> IO.inspect(contact)
        end

        loop(contacts)

      {:delete, id} ->
        new_contacts = Contacts.delete(contacts, id)
        Store.save(new_contacts)
        IO.puts("Contato deletado com sucesso!")
        loop(new_contacts)

      {:buscar_nome, nome} ->
        results = Contacts.buscar_nome(contacts, nome)
        display_contacts(results)
        loop(contacts)

      {:edit, id, attrs} ->
        new_contacts = Contacts.editar(contacts, id, attrs)
        Store.save(new_contacts)
        IO.puts("Contato editado com sucesso!")
        loop(new_contacts)

      :exit ->
        IO.puts("Saindo do CLI. Até logo!")
        :ok

      :invalid ->
        IO.puts("Comando inválido. Tente novamente.")
        loop(contacts)
    end
  end

  defp parse_command("exit"), do: :exit
  defp parse_command("list"), do: {:list}

  defp parse_command("add" <> rest) do
    {opts, _args, _extra} =
      OptionParser.parse(String.split(rest),
        strict: [nome: :string, empresa: :string, telefone: :string, email: :string]
      )

    {:add, opts}
  end

  defp parse_command("delete" <> id_str), do:
    {:delete, String.to_integer(String.trim(id_str))}

  defp parse_command("show" <> id_str), do:
    {:show, String.to_integer(String.trim(id_str))}

  defp parse_command("search" <> nome), do:
    {:buscar_nome, String.trim(nome)}

  defp parse_command("edit" <> rest) do
    [id_str | opts_str] = String.split(rest)
    id = String.to_integer(id_str)

    {opts, _args, _extra} =
      OptionParser.parse(opts_str,
        strict: [nome: :string, empresa: :string, telefone: :string, email: :string]
      )

    {:edit, id, opts}
  end

  defp parse_command(_), do: :invalid

  defp display_contacts([]), do: IO.puts("Nenhum contato encontrado.")

  defp display_contacts(contacts) do
    Enum.each(contacts, fn c ->
      IO.puts("ID: #{c.id}")
      IO.puts("Nome: #{c.nome}")
      IO.puts("Empresa: #{c.empresa}")
      IO.puts("Telefone: #{c.telefone}")
      IO.puts("Email: #{c.email}")
      IO.puts("-------------------------")
    end)
  end

  @moduledoc """
  Documentation for `Cli`.
  """

  @doc """
  Hello world.

  ## Examples

      iex> Cli.hello()
      :world

  """
  def hello do
    :world
  end
end
