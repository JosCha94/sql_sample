DELIMITER $$
CREATE PROCEDURE `SP_createCita`(IN `p_SoliUsr_id` INT, IN `p_fecha` DATE, IN `p_hora_inicio` TIME, OUT `resp` VARCHAR(250) CHARSET utf8mb4)
BEGIN
    DECLARE var1 INT;
    DECLARE EXIT handler for SQLEXCEPTION, SQLWARNING
    BEGIN
GET DIAGNOSTICS CONDITION 1 @sqlstate = RETURNED_SQLSTATE, 
     @errno = MYSQL_ERRNO, @text = MESSAGE_TEXT;

      set resp = 'Ocurrio un error y no se ha podido crear la cita, intentelo nuevamente';      
    END;
    
INSERT INTO `citas`(`idSolicitudUsrRol`, `fecha_cita`, `hora_inicio`, `created_at`, `updated_at`) VALUES (p_SoliUsr_id,p_fecha,p_hora_inicio,CURRENT_TIMESTAMP(),CURRENT_TIMESTAMP());

    set resp = 'Cita creada';      
END $$ 

DELIMITER ;

-----------------------------------------------------------------------------------
-----------------------------------------------------------------------------------

DELIMITER $$
CREATE PROCEDURE `SP_updateCita`(IN `p_cita_id` INT, IN `p_fecha` DATE, IN `p_hora_inicio` TIME,  IN `p_hora_fin` TIME, IN `p_estado` INT, IN `p_citapass` INT, IN `p_obs` TEXT, OUT `resp` VARCHAR(250) CHARSET utf8mb4)
BEGIN
    DECLARE var1 INT;
    DECLARE EXIT handler for SQLEXCEPTION, SQLWARNING
    BEGIN
GET DIAGNOSTICS CONDITION 1 @sqlstate = RETURNED_SQLSTATE, 
     @errno = MYSQL_ERRNO, @text = MESSAGE_TEXT;

      set resp = 'Ocurrio un error y no se ha podido actualizar la cita, intentelo nuevamente';      
    END;

UPDATE `citas` SET `fecha_cita`= p_fecha,`hora_inicio`= p_hora_inicio,`hora_fin`= p_hora_fin ,`estado`= p_estado,`idCitaAnterior`= p_citapass,`Observaciones`= p_obs,`updated_at`=CURRENT_TIMESTAMP() WHERE `idCita`=p_cita_id

    set resp = 'Cita actualizada';      
END $$ 

DELIMITER ;





