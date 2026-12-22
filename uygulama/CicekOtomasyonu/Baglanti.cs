using System.Data;
using System.Data.SqlClient;

namespace CicekOtomasyonu
{
    public static class Baglanti
    {
        public static SqlConnection baglanti = new SqlConnection("Server=.;Database=Çiçek_Otomasyonu;Trusted_Connection=True;TrustServerCertificate=True;");

        public static DataTable TabloGetir(string yordamAdi, params SqlParameter[] parametreler)
        {
            if (baglanti.State != ConnectionState.Open)
            {
                baglanti.Open();
            }

            SqlCommand komut = new SqlCommand(yordamAdi, baglanti);
            komut.CommandType = CommandType.StoredProcedure;

            if (parametreler != null)
            {
                komut.Parameters.AddRange(parametreler);
            }

            SqlDataAdapter adaptor = new SqlDataAdapter(komut);
            DataTable tablo = new DataTable();
            adaptor.Fill(tablo);
            baglanti.Close();
            return tablo;
        }

        public static void Calistir(string yordamAdi, params SqlParameter[] parametreler)
        {
            if (baglanti.State != ConnectionState.Open)
            {
                baglanti.Open();
            }

            SqlCommand komut = new SqlCommand(yordamAdi, baglanti);
            komut.CommandType = CommandType.StoredProcedure;

            if (parametreler != null)
            {
                komut.Parameters.AddRange(parametreler);
            }

            komut.ExecuteNonQuery();
            baglanti.Close();
        }
    }
}
