-- Correlativo del número visible del pedido (PZ-<n>), usado por PedidoRepository.siguienteNumero().
-- Faltaba en el esquema inicial: sin ella el checkout fallaba con "no existe la relación seq_numero_pedido".
create sequence if not exists seq_numero_pedido
    as bigint
    start with 1001
    increment by 1
    minvalue 1
    no cycle;

-- Si ya existieran pedidos con número PZ-<n>, el correlativo sigue después del mayor.
select setval(
    'seq_numero_pedido',
    greatest(
        coalesce((select max(substring(numero from '(\d+)$')::bigint) from pedidos), 0),
        1000
    )
);
