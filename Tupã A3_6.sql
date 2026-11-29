-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------
DROP SCHEMA IF EXISTS `mydb` ;

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `mydb` DEFAULT CHARACTER SET utf8 ;
USE `mydb` ;

-- -----------------------------------------------------
-- Table `mydb`.`Estado`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mydb`.`Estado` ;

CREATE TABLE IF NOT EXISTS `mydb`.`Estado` (
  `id_uf` INT NOT NULL AUTO_INCREMENT,
  `Nome` VARCHAR(200) NOT NULL,
  `Regiao` VARCHAR(45) NOT NULL,
  `sigla` CHAR(2) NOT NULL,
  UNIQUE INDEX `Nome_UNIQUE` (`Nome` ASC) VISIBLE,
  PRIMARY KEY (`id_uf`),
  UNIQUE INDEX `id_uf_UNIQUE` (`id_uf` ASC) VISIBLE,
  UNIQUE INDEX `sigla_UNIQUE` (`sigla` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Municipio`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mydb`.`Municipio` ;

CREATE TABLE IF NOT EXISTS `mydb`.`Municipio` (
  `id_municipio` INT NOT NULL AUTO_INCREMENT,
  `Nome` VARCHAR(200) NOT NULL,
  `id_uf` INT NOT NULL,
  PRIMARY KEY (`id_municipio`),
  UNIQUE INDEX `id_municipio_UNIQUE` (`id_municipio` ASC) VISIBLE,
  INDEX `fk_Municipio_Estado_idx` (`id_uf` ASC) VISIBLE,
  CONSTRAINT `fk_Municipio_Estado`
    FOREIGN KEY (`id_uf`)
    REFERENCES `mydb`.`Estado` (`id_uf`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Evento`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mydb`.`Evento` ;

CREATE TABLE IF NOT EXISTS `mydb`.`Evento` (
  `id_Evento` INT NOT NULL AUTO_INCREMENT,
  `categoria` VARCHAR(400) NOT NULL,
  `escala_severidade` VARCHAR(200) NOT NULL,
  `impacto` VARCHAR(200) NOT NULL,
  `id_municipio` INT NOT NULL,
  PRIMARY KEY (`id_Evento`),
  INDEX `fk_Evento_Municipio1_idx` (`id_municipio` ASC) VISIBLE,
  CONSTRAINT `fk_Evento_Municipio1`
    FOREIGN KEY (`id_municipio`)
    REFERENCES `mydb`.`Municipio` (`id_municipio`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Corpo_observado`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mydb`.`Corpo_observado` ;

CREATE TABLE IF NOT EXISTS `mydb`.`Corpo_observado` (
  `id_Corpo_observado` INT NOT NULL AUTO_INCREMENT,
  `nome` VARCHAR(300) NULL,
  `tipo` VARCHAR(300) NULL,
  `populacao_estimada` INT NULL,
  `modo_de_acesso` VARCHAR(300) NULL,
  `id_municipio` INT NOT NULL,
  PRIMARY KEY (`id_Corpo_observado`),
  INDEX `fk_Corpo_observado_Municipio1_idx` (`id_municipio` ASC) VISIBLE,
  CONSTRAINT `fk_Corpo_observado_Municipio1`
    FOREIGN KEY (`id_municipio`)
    REFERENCES `mydb`.`Municipio` (`id_municipio`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`ocorrencia`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mydb`.`ocorrencia` ;

CREATE TABLE IF NOT EXISTS `mydb`.`ocorrencia` (
  `id_ocorrencia` INT NOT NULL AUTO_INCREMENT,
  `data_referencia` DATE NOT NULL,
  `metrica` FLOAT NOT NULL,
  `unidade_metrica` VARCHAR(10) NOT NULL,
  `id_municipio` INT NOT NULL,
  `id_evento` INT NOT NULL,
  `id_corpo_observado` INT NOT NULL,
  PRIMARY KEY (`id_ocorrencia`),
  INDEX `fk_ocorrencia_Municipio1_idx` (`id_municipio` ASC) VISIBLE,
  INDEX `fk_ocorrencia_Evento1_idx` (`id_evento` ASC) VISIBLE,
  INDEX `fk_ocorrencia_Corpo_observado1_idx` (`id_corpo_observado` ASC) VISIBLE,
  CONSTRAINT `fk_ocorrencia_Municipio1`
    FOREIGN KEY (`id_municipio`)
    REFERENCES `mydb`.`Municipio` (`id_municipio`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_ocorrencia_Evento1`
    FOREIGN KEY (`id_evento`)
    REFERENCES `mydb`.`Evento` (`id_Evento`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_ocorrencia_Corpo_observado1`
    FOREIGN KEY (`id_corpo_observado`)
    REFERENCES `mydb`.`Corpo_observado` (`id_Corpo_observado`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
