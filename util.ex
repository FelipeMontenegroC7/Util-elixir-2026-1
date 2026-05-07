defmodule Util do
  @doc """
  Funcion para mostrar un mensaje en la pantalla
  ## Parámetro
   - mensaje: texto que se le presenta al usuario
  ## Ejemplo
   iex> Util.mostrar_mensaje("Hola Mundo")

   o puede ser

   "Hola Mundo"
   |> Util.mostrar_mensaje()

  """

  def mostrar_mensaje(mensaje) do
    mensaje
    |> IO.puts()
  end

  def ingresar(mensaje, :texto) do
    mensaje
    |> IO.gets()
    |> String.trim()
  end

  def ingresar(mensaje, :entero), do: ingresar(mensaje, &String.to_integer/1, :entero)

  def ingresar(mensaje, :real), do: ingresar(mensaje, &String.to_float/1, :real)

  def ingresar(mensaje, parser, tipo_dato) do
    try do
      mensaje
      |> ingresar(:texto)
      |> parser.()
    rescue
      ArgumentError ->
        "Error, se espera que ingrese un numero #{tipo_dato}\n"
        |> mostrar_error()

        mensaje
        |> ingresar(parser, tipo_dato)
    end
  end

  def mostrar_error(mensaje) do
    IO.puts(:standard_error, mensaje)
  end

  def calcular_permutaciones_circulares(n) do
    (n-1)
    |> calcular_factorial()
  end
  def calcular_factorial(0), do: 1
  def calcular_factorial(m), do: m * calcular_factorial(m - 1)


  def ingresar(mensaje, :boolean) do
    valor =
      mensaje
      |> ingresar(:texto)
      |> String.downcase()

    Enum.member?(["si", "sí", "s"], valor)
  end
end
