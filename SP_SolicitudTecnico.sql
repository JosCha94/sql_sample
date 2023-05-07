DELIMITER $$
CREATE PROCEDURE `SP_createSolicitudTecnico`(IN `p_solicitud` INT, IN `p_tecnico` INT, OUT `resp` VARCHAR(250) CHARSET utf8mb4)
BEGIN
DECLARE EXIT handler for SQLEXCEPTION, SQLWARNING
begin
GET DIAGNOSTICS CONDITION 1 @sqlstate = RETURNED_SQLSTATE, 
 @errno = MYSQL_ERRNO, @text = MESSAGE_TEXT;
IF  @text LIKE '%Duplicate entry%' THEN 
SET resp = 'Este tecnico ya tiene esa solicitud asignada';
    ELSE SET resp = 'No se pudo agregar la solicitud al tecnico';
    END IF;
end;
   INSERT INTO `solicitud_usuario_rol_tecnico`(`idSolicitud`, `TecnicoPK`,`created_at`, `updated_at`) VALUES (p_solicitud,p_tecnico,CURRENT_TIMESTAMP(),CURRENT_TIMESTAMP());   
 SET resp = 'Se agrego la solicitud al tecnico';    
   
END $$ 

DELIMITER ;


-----------------------------------------------------------------------------------
-----------------------------------------------------------------------------------


DELIMITER $$
CREATE PROCEDURE `SP_updateSolicitudTecnico`(
    IN `p_solicitud` INT,
    IN `p_estado` VARCHAR(20),
    IN `p_obs` VARCHAR(100) ,
    OUT `resp` VARCHAR(250) CHARSET utf8mb4
)
BEGIN
    DECLARE EXIT handler for SQLEXCEPTION, SQLWARNING
    begin
        GET DIAGNOSTICS CONDITION 1 @sqlstate = RETURNED_SQLSTATE, 
         @errno = MYSQL_ERRNO, @text = MESSAGE_TEXT;
        SET resp = 'No se pudo actualizar el estado de la solicitud y el tecnico';
    end;
 
 IF p_obs IS NULL THEN
        SET p_obs = '';   -- establece un valor predeterminado para p_obs
    END IF;
    
    UPDATE `solicitud_usuario_rol_tecnico` SET 
        `estado`=p_estado,
        `observaciones`=p_obs,
        `updated_at`=CURRENT_TIMESTAMP() 
    WHERE `idSoliUsrRol`=p_solicitud;
     
    SET resp = 'Se actualizo estado de la solicitud al tecnico';    
END $$ 

DELIMITER ;



