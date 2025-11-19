window.addEventListener("load", function () {
    let jupa = document.getElementById("Barra");
    jupa.innerHTML =
        '<link rel="stylesheet" href="/./static/templates/index.css"/>' +
        '    <nav>\n' +
        '        <ul>\n' +
        '            <li id="logo">Logo</li>\n' +
        '            <li><form id="Busqueda"><fieldset>Busqueda</fieldset></form></li>\n' +
        '            <li><button type="submit" id="BotonBusqueda">Buscar</button></li>\n' +
        '            <li><a href="Inicio.html">Inicio</a></li>\n' +
        '            <li><a href="Categorias.html">Categorias</a></li>\n' +
        '            <li><a href="Contacto.html">Nosotros</a></li>\n' +
        '            <li><a href="Servicios.html">Servicios</a></li>\n' +
        '            <li><button id="registro">Registro</button></li>\n' +
        '            <li><button id="Carro">Carrito</button></li>\n' +
        '        </ul>\n' +
        '    </nav>\n';
});

window.addEventListener("load", function () {
    let pie = document.getElementById("Footer");
    pie.innerHTML =
        "<footer>\n" +
        "    <div id=\"Enlaces Rapidos\"></div>\n" +
        "    <div id=\"Redes sociales\">\n" +
        "        <ul id=\"RedesUL\">\n" +
        "            <li>facebook</li>\n" +
        "            <li>Instagram</li>\n" +
        "            <li>TikTok</li>\n" +
        "        </ul>\n" +
        "    </div>\n" +
        "    <div id=\"Contact\">\n" +
        "        <h1>Contacto</h1>\n" +
        "        <ul>\n" +
        "            <li><a href=\"tel:+50662821116\">Telefono 1</a></li>\n" +
        "            <li><a href=\"mailto:emmanuelcalvopizarro0123@gmail.com\">Email</a></li>\n" +
        "            <li>Ubicados en algun lugar de Liberia</li>\n" +
        "        </ul>\n" +
        "    </div>\n" +
        "</footer>";
});

