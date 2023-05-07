
DELIMITER $$
CREATE PROCEDURE `SP_updateUsuario`(IN `p_user_id` INT, IN `p_nombres` VARCHAR(50), IN `p_apellidos` VARCHAR(50), IN `p_documento` VARCHAR(20), IN `p_numDoc` VARCHAR(12), IN `p_telefono` INT(9), IN `p_correo` VARCHAR(50), OUT `resp` VARCHAR(250) CHARSET utf8mb4)
BEGIN
DECLARE EXIT handler for SQLEXCEPTION, SQLWARNING
begin
GET DIAGNOSTICS CONDITION 1 @sqlstate = RETURNED_SQLSTATE, 
 @errno = MYSQL_ERRNO, @text = MESSAGE_TEXT;

IF  @text LIKE '%usuarios_numero_documento_unique%' THEN
SET resp = 'Ese numero de documento ya se encuemtra registrado para otro usuario';
ELSEIF  @text LIKE '%usuarios_correo_unique%' THEN
SET resp = 'Esa dirección de correo ya se encuemtra registrado en el sistema para otro usuario';
ELSE
SET resp = 'No se ha podido actualizar al usuario';
END IF;
end;
   UPDATE `usuarios` SET `nombres`=p_nombres,`apellidos`=p_apellidos,`tipo_documento`=p_documento,`numero_documento`=p_numDoc,`telefono`=p_telefono,`correo`=p_correo,`updated_at`=CURRENT_TIMESTAMP WHERE `idUsuario`=p_user_id;    
SET resp = 'Se actualizo al usuario';  
END$$
DELIMITER ;
