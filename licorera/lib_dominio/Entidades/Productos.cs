using System.ComponentModel.DataAnnotations.Schema;

namespace lib_dominio.Entidades
{
    public class Productos
    {
        public int Id { get; set; }
        public string? Codigo { get; set; }
        public string? Nombre { get; set; }
        public string? Lote { get; set; }
        public int Cantidad { get; set; }
        public decimal Precio { get; set; }
        public int Distribuidor { get; set; }

        [ForeignKey("Distribuidor")] public Distribuidores? _Distribuidor { get; set; }
    }
}