DELIMITER $$
CREATE DEFINER=`root`@`localhost` PROCEDURE `SP_createSolicitud`(IN `p_user_id` INT, IN `p_servicios` VARCHAR(250), IN `p_equipo` VARCHAR(20), IN `p_atencion` VARCHAR(20), IN `p_problema` TEXT, IN `p_direccion` VARCHAR(255), IN `p_fecha` DATE, IN `p_hora` TIME, IN `p_tecnico_id` INT, OUT `resp` VARCHAR(250) CHARSET utf8mb4)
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

    SET var1  =  (SELECT `idUsuarioRol` FROM `usuario_rol` WHERE idUsuario = p_user_id AND idRol = 2);

    INSERT INTO `solicitudes`(`ClientePK`, `servicio`, `equipo`, `modo_atencion`, `detalle_problema`, `direccion`, `fecha`, `hora`,`created_at`, `updated_at`) 
    VALUES (var1,p_servicios,p_equipo,p_atencion,p_problema,p_direccion,p_fecha,p_hora,CURRENT_TIMESTAMP(),CURRENT_TIMESTAMP());

SET var1 = LAST_INSERT_ID();

CALL SP_createSolicitudTecnico(var1, p_tecnico_id, @resp);

    COMMIT;
    set resp = 'Solicitud creada';      
END$$
DELIMITER ;