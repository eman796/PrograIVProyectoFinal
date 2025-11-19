create table categorias
(
    categoriaId int         not null
        primary key,
    nombre      varchar(50) null,
    descripcion text        null
);

create table productos
(
    idProducto  int         not null
        primary key,
    Nombre      varchar(50) not null,
    descripcion text        not null,
    precio      double      not null,
    stock       tinyint(1)  not null,
    categoriaid int         not null,
    constraint productos_categorias_categoriaId_fk
        foreign key (categoriaid) references categorias (categoriaId)
);

create table users
(
    idUser         int          not null
        primary key,
    nombreCompleto text         null,
    email          varchar(100) null,
    telefono       int          null,
    contrasenna    varchar(500) null
);

create table carritos
(
    idCarrito     int                                not null
        primary key,
    idUsuario     int                                not null,
    FechaCreacion datetime default CURRENT_TIMESTAMP null,
    constraint carritos_users_idUser_fk
        foreign key (idUsuario) references users (idUser)
);

create table carritodetalles
(
    idDetalle  int    not null
        primary key,
    idCarrito  int    not null,
    idProducto int    not null,
    cantidad   double not null,
    constraint carritodetalles_carritos_idCarrito_fk
        foreign key (idCarrito) references carritos (idCarrito),
    constraint carritodetalles_productos_idProducto_fk
        foreign key (idProducto) references productos (idProducto)
);

create table cotizaciones
(
    idcotizacion    int                                not null
        primary key,
    idUser          int                                not null,
    fechaCotizacion datetime default CURRENT_TIMESTAMP null,
    total           double                             null,
    estado          varchar(25)                        null,
    constraint cotizaciones_users_idUser_fk
        foreign key (idUser) references users (idUser)
);

create table ventas
(
    idVenta    int                                not null
        primary key,
    idUser     int                                not null,
    fechaVenta datetime default CURRENT_TIMESTAMP null,
    total      float                              not null,
    Metodo     varchar(25)                        not null,
    constraint ventas_users_idUser_fk
        foreign key (idUser) references users (idUser)
);

create table detalleventas
(
    idDetalle  int    not null
        primary key,
    idVentas   int    not null,
    idProducto int    not null,
    cantidad   float  not null,
    precio     double not null,
    constraint detalleventas_productos_idProducto_fk
        foreign key (idProducto) references productos (idProducto),
    constraint detalleventas_ventas_idVenta_fk
        foreign key (idVentas) references ventas (idVenta)
);

create table reparaciones
(
    idReparacion   int                                not null
        primary key,
    idVenta        int                                not null,
    idUsuario      int                                not null,
    Problema       text                               not null,
    fechaSolicitud datetime default CURRENT_TIMESTAMP null,
    estado         varchar(10)                        null,
    constraint reparaciones_users_idUser_fk
        foreign key (idUsuario) references users (idUser),
    constraint reparaciones_ventas_idVenta_fk
        foreign key (idVenta) references ventas (idVenta)
);
CREATE ROLE cliente_web;
GRANT SELECT ON categorias TO cliente_web;
GRANT SELECT ON productos TO cliente_web;
GRANT INSERT, UPDATE ON users TO cliente_web;
GRANT INSERT, UPDATE ON carritos TO cliente_web;
GRANT INSERT, UPDATE ON carritodetalles TO cliente_web;
GRANT INSERT ON ventas TO cliente_web;
GRANT INSERT ON detalleventas TO cliente_web;
GRANT INSERT ON cotizaciones TO cliente_web;
GRANT INSERT ON reparaciones TO cliente_web;

CREATE ROLE colaborador_web;

GRANT SELECT ON categorias TO colaborador_web;
GRANT SELECT, INSERT, UPDATE ON productos TO colaborador_web;
GRANT SELECT, INSERT, UPDATE ON ventas TO colaborador_web;
GRANT SELECT, INSERT, UPDATE ON detalleventas TO colaborador_web;
GRANT SELECT, INSERT, UPDATE ON cotizaciones TO colaborador_web;
GRANT SELECT, INSERT, UPDATE ON reparaciones TO colaborador_web;

CREATE ROLE admin_web;

-- Permisos completos sobre todas las tablas
GRANT ALL PRIVILEGES ON categorias TO admin_web;
GRANT ALL PRIVILEGES ON productos TO admin_web;
GRANT ALL PRIVILEGES ON users TO admin_web;
GRANT ALL PRIVILEGES ON carritos TO admin_web;
GRANT ALL PRIVILEGES ON carritodetalles TO admin_web;
GRANT ALL PRIVILEGES ON cotizaciones TO admin_web;
GRANT ALL PRIVILEGES ON ventas TO admin_web;
GRANT ALL PRIVILEGES ON detalleventas TO admin_web;
GRANT ALL PRIVILEGES ON reparaciones TO admin_web;

CREATE USER 'Clientes'@'localhost' IDENTIFIED BY 'PasswordCliente123';
grant cliente_web to 'Clientes'@'localhost';
set default role 'cliente_web' to 'Clientes'@'localhost';
CREATE USER 'colaborador'@'localhost' IDENTIFIED BY 'PasswordColaborador123';
grant colaborador_web to 'colaborador'@'localhost';
set default role 'colaborador_web' to 'colaborador'@'localhost';
CREATE USER 'admin'@'localhost' IDENTIFIED BY 'PasswordAdmin123';
grant admin_web to 'admin'@'localhost';
set default role 'admin_web' to 'admin'@'localhost';
