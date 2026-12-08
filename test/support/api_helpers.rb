module ApiHelpers
  MISSING_ID = 0

  NEW_PASSWORD = "New-pass-456"

  def register(nombre:, email:, password:, rol:)
    post "/api/v1/register", params: { nombre: nombre, email: email, password: password, rol: rol }, as: :json
  end

  def create_account(nombre:, email:, password:, rol:)
    register(nombre: nombre, email: email, password: password, rol: rol)
    assert_response :created
    { id: json["user"]["id"], token: json["token"], alumno_id: json["user"]["alumno_id"] }
  end

  def create_alumno(token, nombre:, **attributes)
    post "/api/v1/alumnos", params: { nombre: nombre, **attributes }, headers: auth_headers(token), as: :json
    assert_response :created
    json
  end

  def record_sesion(token, alumno, juego: "Puzzle", aciertos: 3, intentos: 4, fecha: nil)
    post "/api/v1/sesiones", params: { alumno: alumno["nombre"], alumno_id: alumno["id"], juego: juego,
                                       aciertos: aciertos, intentos: intentos, fecha: fecha }.compact,
                             headers: auth_headers(token), as: :json
    assert_response :created
    json
  end
end
