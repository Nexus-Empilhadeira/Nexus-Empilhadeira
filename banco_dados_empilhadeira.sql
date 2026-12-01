
-- ==========================================
-- PROJETO: INDD - MANUFATURA DIGITAL 2026/2
-- EQUIPAMENTO: EMPILHADEIRA STEAM EP-3
-- ==========================================

-- 1. CRIAR BANCO DE DADOS
CREATE DATABASE IF NOT EXISTS manufatura_digital
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE manufatura_digital;

-- 2. CRIAR TABELA
CREATE TABLE IF NOT EXISTS mapeamento_hardware (
    id INT AUTO_INCREMENT PRIMARY KEY,
    modulo_shield VARCHAR(100) NOT NULL,
    subsistema VARCHAR(150),
    pino_shield VARCHAR(30),
    pino_esp32 VARCHAR(30),
    numero_pino INT,
    tipo_sinal VARCHAR(100),
    funcao_projeto TEXT,
    observacoes TEXT
);

-- 3. INSERIR DADOS DA PLANILHA
INSERT INTO mapeamento_hardware
(modulo_shield, subsistema, pino_shield, pino_esp32,
 numero_pino, tipo_sinal, funcao_projeto, observacoes)
VALUES

('Alimentação Geral', 'Energia', '5V / VIN', 'VIN', 19,
 'Alimentação DC (5V)',
 'Entrada de energia principal da placa',
 'Tensão recomendada: 5V regulado externo'),

('Alimentação Geral', 'Aterramento', 'GND', 'GND', 38,
 'Referência 0V',
 'Aterramento comum do circuito',
 'Unificar GND do ESP32 com fonte de atuadores e sensores'),

('Alimentação Geral', 'Energia', '3V3', 'V', 1,
 'Alimentação DC (3V)',
 'Saída de alimentação', NULL),

('Umidade/temperatura', 'Sensor DHT22', 'SDA', 'GPIO 21', 33,
 'I2C (SDA)',
 'Temperatura e umidade do ambiente', NULL),

('Servo motor SG90', 'Servo motor SG90', 'SCL', 'GPIO 22', 36,
 'Saída Digital (PWM/Pulso)',
 'Sobe e desce o garfo do pallet', NULL),

('vago', NULL, NULL, 'GPIO 25', 9,
 NULL, NULL, NULL),

('Controle de Movimento', 'Ponte H IN1 Lado DIREITO (L298N)',
 'IN1', 'GPIO 26', 10,
 'Saída Digital',
 'Pulso do motor do lado direito', NULL),

('Controle de Movimento', 'Ponte H IN2 Lado DIREITO (L298N)',
 'IN2', 'GPIO 27', 11,
 'Saída Digital (PWM/Pulso)',
 'Pulso do motor do lado direito', NULL),

('Controle de Movimento', 'Ponte H IN3 Lado ESQUERDO (L298N)',
 'IN3', 'GPIO 14', 12,
 'Saída Digital',
 'Pulso do motor do lado esquerdo', NULL),

('Controle de Movimento', 'Ponte H IN4 Lado ESQUERDO (L298N)',
 'IN4', 'GPIO 12', 13,
 'Saída Digital',
 'Pulso do motor do lado esquerdo', NULL),

('vago', NULL, NULL, 'GPIO 33', 8,
 NULL, NULL, NULL),

('Sensores Industriais', 'Fim de curso garfo superior (REED RELE)',
 'Contato NO', 'GPIO 34', 5,
 'Entrada Digital (GPI)',
 'Detecção de posição inicial (Home X)',
 'Pino exclusivo de ENTRADA. Requer resistor pull-up'),

('Sensores Industriais', 'Fim de curso garfo superior (REED RELE)',
 'Contato NO', 'GPIO 35', 6,
 'Entrada Digital (GPI)',
 'Detecção de posição inicial (Home Y)',
 'Pino exclusivo de ENTRADA. Requer resistor pull-up'),

('Segurança Industrial', 'Botão Parada de Emergência',
 'Contato NO', 'GPIO 39', 4,
 'Entrada Digital / Interrupção',
 'Interrupção imediata de segurança (E-Stop)',
 'Pino exclusivo de ENTRADA'),

('RFID MISO', 'RFID (RC522)', 'MISO', 'GPIO 19', 31,
 'SPI (MISO)',
 'Leitura de tags RFID', NULL),

('RFID SCK', 'RFID (RC522)', 'SCK', 'GPIO 18', 30,
 'SPI (SCK)',
 'Clock da comunicação SPI', 'Barramento SPI'),

('RFID SS/SDA', 'RFID (RC522)', 'SS', 'GPIO 5', 29,
 'SPI SS',
 'Habilitação da leitura do MAX6675', NULL),

('RFID MOSI', 'RFID (RC522)', 'MOSI', 'GPIO 23', 37,
 'SPI MOSI', NULL, NULL),

('RFID RST', 'RFID (RC522)', 'RST', 'GPIO 13', 20,
 'RST',
 'Acionamento do Spindle / Ferramenta Principal', NULL),

('Buzzer', 'Buzzer (PWM)', 'PWM', 'GPIO 15', 23,
 'Saída Digital',
 'Indicador áudio-visual: Máquina em Execução',
 'Aciona lâmpada verde da torre status'),

('LED (YELLOW)', 'LED DIREITO', 'LED YELLOW', 'GPIO 4', 26,
 'Saída Digital',
 'Indicador visual/sonoro: Alarme / Parada',
 'Aciona seta direita / buzzer de alerta'),

('Radar TRIGGER', 'Sensor de Distância Ultrassônico HC-SR04',
 'TRIGGER', 'GPIO 16 (RX2)', 27,
 'UART RX',
 'Recepção de dados Modbus RTU', NULL),

('Radar ECHO', 'Sensor de Distância Ultrassônico HC-SR04',
 'ECHO', 'GPIO 17 (TX2)', 28,
 'UART TX',
 'Transmissão de dados Modbus RTU', NULL),

('LED (YELLOW)', 'LED ESQUERDO', 'LED YELLOW', 'GPIO 32', 7,
 'Saída Digital',
 'Controle de direção Half-Duplex RS485',
 'Aciona seta esquerda / buzzer de alerta'),

('LED (GREEN)', 'LED Máquina ligada', 'LED GREEN', 'GPIO 2', 24,
 'Saída Digital',
 'Status de conectividade WiFi/heartbeat',
 'LED integrado na placa ESP32 DevKit V1');

-- 4. CONSULTAR TODOS OS REGISTROS
SELECT *
FROM mapeamento_hardware
ORDER BY id;

-- 5. CONSULTAR COMPONENTES E PINOS
SELECT
    modulo_shield,
    subsistema,
    pino_shield,
    pino_esp32,
    numero_pino
FROM mapeamento_hardware;
