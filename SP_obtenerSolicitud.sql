DELIMITER $$
CREATE DEFINER=`root`@`localhost` PROCEDURE `SP_obtenerSolicitud`(IN `p_user_id` INT, OUT `resp` VARCHAR(250) CHARSET utf8mb4)
BEGIN
    DECLARE var1 INT;
    DECLARE EXIT handler for SQLEXCEPTION, SQLWARNING
    BEGIN
GET DIAGNOSTICS CONDITION 1 @sqlstate = RETURNED_SQLSTATE, 
     @errno = MYSQL_ERRNO, @text = MESSAGE_TEXT;
        ROLLBACK;
     	-- set resp = @text;   
        set resp = 'Ocurrio un error y no se ha podido hacer la solicitud, intentelo nuevamente';    
    END;
    
    START TRANSACTION;

    SET var1  =  (SELECT usuario_rol.idUsuarioRol
FROM usuarios
JOIN usuario_rol ON usuarios.idUsuario = usuario_rol.idUsuario
JOIN roles ON usuario_rol.idRol = roles.idRol
WHERE roles.nombre = 'Cliente' AND usuarios.idUsuario = p_user_id;);

    SELECT * FROM `solicitudes` WHERE ClientePK = var1;

    COMMIT;
    set resp = 'Solicitudes';      
END$$
DELIMITER ;