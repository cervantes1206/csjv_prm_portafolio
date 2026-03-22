CREATE TABLE users (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,

  documento VARCHAR(30) NOT NULL UNIQUE,
  nombre_completo VARCHAR(150) NOT NULL,

  rol ENUM('superadmin','admin','mentor','student') NOT NULL,

  sede VARCHAR(80) NULL,
  grado VARCHAR(20) NULL,
  grupo VARCHAR(20) NULL,

  email VARCHAR(190) NULL UNIQUE,
  password_hash VARCHAR(255) NULL,

  estado ENUM('activo','inactivo') NOT NULL DEFAULT 'activo',
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,

  INDEX idx_users_rol (rol),
  INDEX idx_users_sede (sede)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;



CREATE TABLE student_profiles (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  user_id BIGINT UNSIGNED NOT NULL UNIQUE,

  codigo_alumno VARCHAR(30) NULL,
  doc_alumno VARCHAR(30) NULL,
  tipo_documento VARCHAR(20) NULL,
  lugar_expedicion VARCHAR(80) NULL,
  fecha_nacimiento DATE NULL,
  genero ENUM('M','F','Otro') NULL,

  grupo VARCHAR(20) NULL,
  grado VARCHAR(20) NULL,

  nombre_padre VARCHAR(150) NULL,
  nombre_madre VARCHAR(150) NULL,

  email_padre VARCHAR(190) NULL,
  email_madre VARCHAR(190) NULL,
  email_alumno VARCHAR(190) NULL,

  celular_padre VARCHAR(30) NULL,
  celular_madre VARCHAR(30) NULL,

  sede VARCHAR(80) NULL,
  escuela VARCHAR(80) NULL,

  estado ENUM('activo','inactivo') NOT NULL DEFAULT 'activo',
  fecha_registro DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

  mentor_user_id BIGINT UNSIGNED NULL,

  CONSTRAINT fk_student_user
    FOREIGN KEY (user_id) REFERENCES users(id)
    ON DELETE CASCADE,

  CONSTRAINT fk_student_mentor
    FOREIGN KEY (mentor_user_id) REFERENCES users(id)
    ON DELETE SET NULL,

  INDEX idx_student_sede (sede),
  INDEX idx_student_grado_grupo (grado, grupo)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


CREATE TABLE mentor_profiles (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  user_id BIGINT UNSIGNED NOT NULL UNIQUE,

  documento VARCHAR(30) NULL,
  nombre_completo VARCHAR(150) NULL,

  sede VARCHAR(80) NULL,
  escuela VARCHAR(80) NULL,
  area VARCHAR(80) NULL,

  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

  CONSTRAINT fk_mentor_user
    FOREIGN KEY (user_id) REFERENCES users(id)
    ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
