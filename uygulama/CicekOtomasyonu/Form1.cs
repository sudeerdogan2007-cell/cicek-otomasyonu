using System;
using System.Data.SqlClient;
using System.Drawing;
using System.Windows.Forms;

namespace CicekOtomasyonu
{
    public partial class Form1 : Form
    {
        public Form1()
        {
            InitializeComponent();
            TemaUygula();
        }

        private void TemaUygula()
        {
            Color koyuPembe = Color.FromArgb(173, 20, 87);
            Color pembe = Color.FromArgb(233, 30, 99);
            Color acikPembe = Color.FromArgb(255, 228, 236);
            Color cokAcikPembe = Color.FromArgb(255, 245, 248);
            Color yesil = Color.FromArgb(67, 160, 71);
            Color turuncu = Color.FromArgb(245, 124, 0);
            Color kirmizi = Color.FromArgb(211, 47, 47);
            Color gri = Color.FromArgb(120, 144, 156);
            Color yazi = Color.FromArgb(90, 45, 60);
            Color beyaz = Color.White;

            this.BackColor = cokAcikPembe;
            this.ForeColor = yazi;
            this.Text = "✿ Çiçek Otomasyonu ✿";

            TabPage[] sayfalar = { tabPage1, tabPage2, tabPage3, tabPage4, tabPage5, tabPage6, tabPage7 };
            foreach (TabPage sayfa in sayfalar)
            {
                sayfa.BackColor = Color.FromArgb(255, 250, 252);
                sayfa.ForeColor = yazi;
            }

            tabControl1.Font = new Font("Segoe UI", 9.5F, FontStyle.Bold);

            GroupBox[] gruplar = { groupBox1, groupBox2, groupBox3, groupBox4, groupBox5, groupBox6, groupBox7 };
            foreach (GroupBox grup in gruplar)
            {
                grup.BackColor = acikPembe;
                grup.ForeColor = koyuPembe;
                grup.Font = new Font("Segoe UI", 9F, FontStyle.Bold);
                grup.Text = "✿ Bilgiler";

                foreach (Control kontrol in grup.Controls)
                {
                    if (kontrol is Label)
                    {
                        kontrol.BackColor = Color.Transparent;
                        kontrol.ForeColor = yazi;
                        kontrol.Font = new Font("Segoe UI", 9F, FontStyle.Regular);
                    }
                    else if (kontrol is TextBox)
                    {
                        kontrol.BackColor = beyaz;
                        kontrol.ForeColor = yazi;
                        kontrol.Font = new Font("Segoe UI", 9.5F, FontStyle.Regular);
                    }
                    else if (kontrol is ComboBox)
                    {
                        kontrol.BackColor = beyaz;
                        kontrol.ForeColor = yazi;
                        kontrol.Font = new Font("Segoe UI", 9.5F, FontStyle.Regular);
                    }
                }
            }

            groupBox7.Text = "✿ Arama";

            textBox35.Font = new Font("Segoe UI", 10F, FontStyle.Regular);
            label37.Font = new Font("Segoe UI", 9.5F, FontStyle.Bold);
            label37.ForeColor = koyuPembe;
            label38.Font = new Font("Segoe UI", 9F, FontStyle.Italic);
            label38.ForeColor = Color.FromArgb(136, 70, 90);

            DataGridView[] gridler = { dataGridView1, dataGridView2, dataGridView3, dataGridView4, dataGridView5, dataGridView6, dataGridView7 };
            foreach (DataGridView grid in gridler)
            {
                grid.BackgroundColor = beyaz;
                grid.BorderStyle = BorderStyle.FixedSingle;
                grid.GridColor = Color.FromArgb(248, 187, 208);
                grid.EnableHeadersVisualStyles = false;
                grid.ColumnHeadersDefaultCellStyle.BackColor = koyuPembe;
                grid.ColumnHeadersDefaultCellStyle.ForeColor = beyaz;
                grid.ColumnHeadersDefaultCellStyle.SelectionBackColor = koyuPembe;
                grid.ColumnHeadersDefaultCellStyle.SelectionForeColor = beyaz;
                grid.ColumnHeadersDefaultCellStyle.Font = new Font("Segoe UI", 9F, FontStyle.Bold);
                grid.DefaultCellStyle.BackColor = beyaz;
                grid.DefaultCellStyle.ForeColor = yazi;
                grid.DefaultCellStyle.SelectionBackColor = Color.FromArgb(248, 187, 208);
                grid.DefaultCellStyle.SelectionForeColor = yazi;
                grid.AlternatingRowsDefaultCellStyle.BackColor = Color.FromArgb(255, 240, 245);
                grid.RowTemplate.Height = 28;
            }

            Button[] ekleButonlari = { button1, button6, button11, button16, button21, button26, button31 };
            foreach (Button buton in ekleButonlari)
            {
                ButonRenklendir(buton, pembe);
            }

            Button[] listeleButonlari = { button2, button7, button12, button17, button22, button27 };
            foreach (Button buton in listeleButonlari)
            {
                ButonRenklendir(buton, yesil);
            }

            Button[] guncelleButonlari = { button3, button8, button13, button18, button23, button28 };
            foreach (Button buton in guncelleButonlari)
            {
                ButonRenklendir(buton, turuncu);
            }

            Button[] silButonlari = { button4, button9, button14, button19, button24, button29 };
            foreach (Button buton in silButonlari)
            {
                ButonRenklendir(buton, kirmizi);
            }

            Button[] temizleButonlari = { button5, button10, button15, button20, button25, button30, button32 };
            foreach (Button buton in temizleButonlari)
            {
                ButonRenklendir(buton, gri);
            }

            comboBox1.Items.Clear();
            comboBox1.Items.AddRange(new object[] { "Tümü", "Kategoriler", "Tedarikçiler", "Ürünler", "Müşteriler", "Siparişler", "Satışlar" });
            comboBox1.SelectedIndex = 0;
        }

        private void ButonRenklendir(Button buton, Color renk)
        {
            buton.BackColor = renk;
            buton.ForeColor = Color.White;
            buton.FlatStyle = FlatStyle.Flat;
            buton.FlatAppearance.BorderSize = 0;
            buton.Font = new Font("Segoe UI", 9F, FontStyle.Bold);
            buton.Cursor = Cursors.Hand;
            buton.UseVisualStyleBackColor = false;
        }

        private void Form1_Load(object sender, EventArgs e)
        {
            try
            {
                ListeleKategoriler();
                ListeleTedarikciler();
                ListeleUrunler();
                ListeleMusteriler();
                ListeleSiparisler();
                ListeleSatislar();
            }
            catch (Exception ex)
            {
                MessageBox.Show("Hata: " + ex.Message);
            }
        }

        private void ListeleKategoriler()
        {
            dataGridView1.DataSource = Baglanti.TabloGetir("sp_KategorileriListele");
        }

        private void TemizleKategoriler()
        {
            textBox1.Text = "";
            textBox2.Text = "";
            textBox3.Text = "";
        }

        private void dataGridView1_CellClick(object sender, DataGridViewCellEventArgs e)
        {
            if (e.RowIndex < 0)
            {
                return;
            }

            textBox1.Text = dataGridView1.Rows[e.RowIndex].Cells["Kategori_id"].Value.ToString();
            textBox2.Text = dataGridView1.Rows[e.RowIndex].Cells["Kategori_adi"].Value.ToString();
            textBox3.Text = dataGridView1.Rows[e.RowIndex].Cells["Aciklama"].Value.ToString();
        }

        private void button1_Click(object sender, EventArgs e)
        {
            if (textBox2.Text.Trim() == "")
            {
                MessageBox.Show("Kategori adı boş olamaz.");
                return;
            }

            try
            {
                object aciklama = DBNull.Value;
                if (textBox3.Text.Trim() != "")
                {
                    aciklama = textBox3.Text.Trim();
                }

                Baglanti.Calistir(
                    "sp_KategoriEkle",
                    new SqlParameter("@Kategori_adi", textBox2.Text.Trim()),
                    new SqlParameter("@Aciklama", aciklama));

                ListeleKategoriler();
                TemizleKategoriler();
            }
            catch (Exception ex)
            {
                MessageBox.Show("Hata: " + ex.Message);
            }
        }

        private void button2_Click(object sender, EventArgs e)
        {
            try
            {
                ListeleKategoriler();
            }
            catch (Exception ex)
            {
                MessageBox.Show("Hata: " + ex.Message);
            }
        }

        private void button3_Click(object sender, EventArgs e)
        {
            if (textBox1.Text.Trim() == "" || textBox2.Text.Trim() == "")
            {
                MessageBox.Show("Lütfen tablodan bir kayıt seç ve kategori adını doldur.");
                return;
            }

            try
            {
                object aciklama = DBNull.Value;
                if (textBox3.Text.Trim() != "")
                {
                    aciklama = textBox3.Text.Trim();
                }

                Baglanti.Calistir(
                    "sp_KategoriGuncelle",
                    new SqlParameter("@Kategori_id", Convert.ToInt32(textBox1.Text)),
                    new SqlParameter("@Kategori_adi", textBox2.Text.Trim()),
                    new SqlParameter("@Aciklama", aciklama));

                ListeleKategoriler();
                TemizleKategoriler();
            }
            catch (Exception ex)
            {
                MessageBox.Show("Hata: " + ex.Message);
            }
        }

        private void button4_Click(object sender, EventArgs e)
        {
            if (textBox1.Text.Trim() == "")
            {
                MessageBox.Show("Lütfen tablodan bir kayıt seç.");
                return;
            }

            if (MessageBox.Show("Bu kategoriyi silmek istiyor musun?", "Onay", MessageBoxButtons.YesNo, MessageBoxIcon.Question) != DialogResult.Yes)
            {
                return;
            }

            try
            {
                Baglanti.Calistir(
                    "sp_KategoriSil",
                    new SqlParameter("@Kategori_id", Convert.ToInt32(textBox1.Text)));

                ListeleKategoriler();
                TemizleKategoriler();
            }
            catch (Exception ex)
            {
                MessageBox.Show("Hata: " + ex.Message);
            }
        }

        private void button5_Click(object sender, EventArgs e)
        {
            TemizleKategoriler();
        }

        private void ListeleTedarikciler()
        {
            dataGridView2.DataSource = Baglanti.TabloGetir("sp_TedarikcileriListele");
        }

        private void TemizleTedarikciler()
        {
            textBox4.Text = "";
            textBox5.Text = "";
            textBox6.Text = "";
            textBox7.Text = "";
            textBox8.Text = "";
        }

        private void dataGridView2_CellClick(object sender, DataGridViewCellEventArgs e)
        {
            if (e.RowIndex < 0)
            {
                return;
            }

            textBox4.Text = dataGridView2.Rows[e.RowIndex].Cells["Tedarikçi_İd"].Value.ToString();
            textBox5.Text = dataGridView2.Rows[e.RowIndex].Cells["Firma_Adi"].Value.ToString();
            textBox6.Text = dataGridView2.Rows[e.RowIndex].Cells["Yetkili_Kisi"].Value.ToString();
            textBox7.Text = dataGridView2.Rows[e.RowIndex].Cells["Telefon"].Value.ToString();
            textBox8.Text = dataGridView2.Rows[e.RowIndex].Cells["Sehir"].Value.ToString();
        }

        private void button6_Click(object sender, EventArgs e)
        {
            if (textBox5.Text.Trim() == "" || textBox6.Text.Trim() == "" || textBox7.Text.Trim() == "" || textBox8.Text.Trim() == "")
            {
                MessageBox.Show("Firma adı, yetkili kişi, telefon ve şehir boş olamaz.");
                return;
            }

            try
            {
                Baglanti.Calistir(
                    "sp_TedarikciEkle",
                    new SqlParameter("@Firma_Adi", textBox5.Text.Trim()),
                    new SqlParameter("@Yetkili_Kisi", textBox6.Text.Trim()),
                    new SqlParameter("@Telefon", textBox7.Text.Trim()),
                    new SqlParameter("@Sehir", textBox8.Text.Trim()));

                ListeleTedarikciler();
                TemizleTedarikciler();
            }
            catch (Exception ex)
            {
                MessageBox.Show("Hata: " + ex.Message);
            }
        }

        private void button7_Click(object sender, EventArgs e)
        {
            try
            {
                ListeleTedarikciler();
            }
            catch (Exception ex)
            {
                MessageBox.Show("Hata: " + ex.Message);
            }
        }

        private void button8_Click(object sender, EventArgs e)
        {
            if (textBox4.Text.Trim() == "" || textBox5.Text.Trim() == "" || textBox6.Text.Trim() == "" || textBox7.Text.Trim() == "" || textBox8.Text.Trim() == "")
            {
                MessageBox.Show("Lütfen tablodan bir kayıt seç ve gerekli alanları doldur.");
                return;
            }

            try
            {
                Baglanti.Calistir(
                    "sp_TedarikciGuncelle",
                    new SqlParameter("@Tedarikçi_İd", Convert.ToInt32(textBox4.Text)),
                    new SqlParameter("@Firma_Adi", textBox5.Text.Trim()),
                    new SqlParameter("@Yetkili_Kisi", textBox6.Text.Trim()),
                    new SqlParameter("@Telefon", textBox7.Text.Trim()),
                    new SqlParameter("@Sehir", textBox8.Text.Trim()));

                ListeleTedarikciler();
                TemizleTedarikciler();
            }
            catch (Exception ex)
            {
                MessageBox.Show("Hata: " + ex.Message);
            }
        }

        private void button9_Click(object sender, EventArgs e)
        {
            if (textBox4.Text.Trim() == "")
            {
                MessageBox.Show("Lütfen tablodan bir kayıt seç.");
                return;
            }

            if (MessageBox.Show("Bu tedarikçiyi silmek istiyor musun?", "Onay", MessageBoxButtons.YesNo, MessageBoxIcon.Question) != DialogResult.Yes)
            {
                return;
            }

            try
            {
                Baglanti.Calistir(
                    "sp_TedarikciSil",
                    new SqlParameter("@Tedarikçi_İd", Convert.ToInt32(textBox4.Text)));

                ListeleTedarikciler();
                TemizleTedarikciler();
            }
            catch (Exception ex)
            {
                MessageBox.Show("Hata: " + ex.Message);
            }
        }

        private void button10_Click(object sender, EventArgs e)
        {
            TemizleTedarikciler();
        }

        private void ListeleUrunler()
        {
            dataGridView3.DataSource = Baglanti.TabloGetir("sp_UrunleriListele");
        }

        private void TemizleUrunler()
        {
            textBox9.Text = "";
            textBox10.Text = "";
            textBox11.Text = "";
            textBox12.Text = "";
            textBox13.Text = "";
            textBox14.Text = "";
            textBox15.Text = "";
        }

        private void dataGridView3_CellClick(object sender, DataGridViewCellEventArgs e)
        {
            if (e.RowIndex < 0)
            {
                return;
            }

            textBox9.Text = dataGridView3.Rows[e.RowIndex].Cells["Urun_Id"].Value.ToString();
            textBox10.Text = dataGridView3.Rows[e.RowIndex].Cells["Kategori_Id"].Value.ToString();
            textBox11.Text = dataGridView3.Rows[e.RowIndex].Cells["Tedarikci_Id"].Value.ToString();
            textBox12.Text = dataGridView3.Rows[e.RowIndex].Cells["Urun_Adı"].Value.ToString();
            textBox13.Text = dataGridView3.Rows[e.RowIndex].Cells["Birim_Fiyat"].Value.ToString();
            textBox14.Text = dataGridView3.Rows[e.RowIndex].Cells["Stok_Adedi"].Value.ToString();

            object aktif = dataGridView3.Rows[e.RowIndex].Cells["Aktif_mi"].Value;
            if (aktif == null || aktif == DBNull.Value)
            {
                textBox15.Text = "0";
            }
            else
            {
                if (Convert.ToBoolean(aktif))
                {
                    textBox15.Text = "1";
                }
                else
                {
                    textBox15.Text = "0";
                }
            }
        }

        private void button11_Click(object sender, EventArgs e)
        {
            if (textBox10.Text.Trim() == "" || textBox11.Text.Trim() == "" || textBox12.Text.Trim() == "" || textBox13.Text.Trim() == "" || textBox14.Text.Trim() == "")
            {
                MessageBox.Show("Kategori ID, tedarikçi ID, ürün adı, birim fiyat ve stok adedi boş olamaz.");
                return;
            }

            try
            {
                bool aktifMi = true;
                if (textBox15.Text.Trim() != "")
                {
                    aktifMi = Convert.ToInt32(textBox15.Text.Trim()) == 1;
                }

                Baglanti.Calistir(
                    "sp_UrunEkle",
                    new SqlParameter("@Kategori_Id", Convert.ToInt32(textBox10.Text)),
                    new SqlParameter("@Tedarikçi_İd", Convert.ToInt32(textBox11.Text)),
                    new SqlParameter("@Urun_Adı", textBox12.Text.Trim()),
                    new SqlParameter("@Birim_Fiyat", Convert.ToDecimal(textBox13.Text)),
                    new SqlParameter("@Stok_Adedi", Convert.ToInt32(textBox14.Text)),
                    new SqlParameter("@Aktif_mi", aktifMi));

                ListeleUrunler();
                TemizleUrunler();
            }
            catch (Exception ex)
            {
                MessageBox.Show("Hata: " + ex.Message);
            }
        }

        private void button12_Click(object sender, EventArgs e)
        {
            try
            {
                ListeleUrunler();
            }
            catch (Exception ex)
            {
                MessageBox.Show("Hata: " + ex.Message);
            }
        }

        private void button13_Click(object sender, EventArgs e)
        {
            if (textBox9.Text.Trim() == "" || textBox10.Text.Trim() == "" || textBox11.Text.Trim() == "" || textBox12.Text.Trim() == "" || textBox13.Text.Trim() == "" || textBox14.Text.Trim() == "")
            {
                MessageBox.Show("Lütfen tablodan bir kayıt seç ve gerekli alanları doldur.");
                return;
            }

            try
            {
                bool aktifMi = true;
                if (textBox15.Text.Trim() != "")
                {
                    aktifMi = Convert.ToInt32(textBox15.Text.Trim()) == 1;
                }

                Baglanti.Calistir(
                    "sp_UrunGuncelle",
                    new SqlParameter("@Urun_Id", Convert.ToInt32(textBox9.Text)),
                    new SqlParameter("@Kategori_Id", Convert.ToInt32(textBox10.Text)),
                    new SqlParameter("@Tedarikçi_İd", Convert.ToInt32(textBox11.Text)),
                    new SqlParameter("@Urun_Adı", textBox12.Text.Trim()),
                    new SqlParameter("@Birim_Fiyat", Convert.ToDecimal(textBox13.Text)),
                    new SqlParameter("@Stok_Adedi", Convert.ToInt32(textBox14.Text)),
                    new SqlParameter("@Aktif_mi", aktifMi));

                ListeleUrunler();
                TemizleUrunler();
            }
            catch (Exception ex)
            {
                MessageBox.Show("Hata: " + ex.Message);
            }
        }

        private void button14_Click(object sender, EventArgs e)
        {
            if (textBox9.Text.Trim() == "")
            {
                MessageBox.Show("Lütfen tablodan bir kayıt seç.");
                return;
            }

            if (MessageBox.Show("Bu ürünü silmek istiyor musun?", "Onay", MessageBoxButtons.YesNo, MessageBoxIcon.Question) != DialogResult.Yes)
            {
                return;
            }

            try
            {
                Baglanti.Calistir(
                    "sp_UrunSil",
                    new SqlParameter("@Urun_Id", Convert.ToInt32(textBox9.Text)));

                ListeleUrunler();
                TemizleUrunler();
            }
            catch (Exception ex)
            {
                MessageBox.Show("Hata: " + ex.Message);
            }
        }

        private void button15_Click(object sender, EventArgs e)
        {
            TemizleUrunler();
        }

        private void ListeleMusteriler()
        {
            dataGridView4.DataSource = Baglanti.TabloGetir("sp_MusterileriListele");
        }

        private void TemizleMusteriler()
        {
            textBox16.Text = "";
            textBox17.Text = "";
            textBox18.Text = "";
            textBox19.Text = "";
            textBox20.Text = "";
        }

        private void dataGridView4_CellClick(object sender, DataGridViewCellEventArgs e)
        {
            if (e.RowIndex < 0)
            {
                return;
            }

            textBox16.Text = dataGridView4.Rows[e.RowIndex].Cells["Musteri_Id"].Value.ToString();
            textBox17.Text = dataGridView4.Rows[e.RowIndex].Cells["Ad_Soyad"].Value.ToString();
            textBox18.Text = dataGridView4.Rows[e.RowIndex].Cells["Telefon"].Value.ToString();
            textBox19.Text = dataGridView4.Rows[e.RowIndex].Cells["Eposta"].Value.ToString();
            textBox20.Text = dataGridView4.Rows[e.RowIndex].Cells["Adres"].Value.ToString();
        }

        private void button16_Click(object sender, EventArgs e)
        {
            if (textBox17.Text.Trim() == "" || textBox18.Text.Trim() == "" || textBox20.Text.Trim() == "")
            {
                MessageBox.Show("Ad soyad, telefon ve adres boş olamaz.");
                return;
            }

            try
            {
                object eposta = DBNull.Value;
                if (textBox19.Text.Trim() != "")
                {
                    eposta = textBox19.Text.Trim();
                }

                Baglanti.Calistir(
                    "sp_MusteriEkle",
                    new SqlParameter("@Ad_Soyad", textBox17.Text.Trim()),
                    new SqlParameter("@Telefon", textBox18.Text.Trim()),
                    new SqlParameter("@Eposta", eposta),
                    new SqlParameter("@Adres", textBox20.Text.Trim()));

                ListeleMusteriler();
                TemizleMusteriler();
            }
            catch (Exception ex)
            {
                MessageBox.Show("Hata: " + ex.Message);
            }
        }

        private void button17_Click(object sender, EventArgs e)
        {
            try
            {
                ListeleMusteriler();
            }
            catch (Exception ex)
            {
                MessageBox.Show("Hata: " + ex.Message);
            }
        }

        private void button18_Click(object sender, EventArgs e)
        {
            if (textBox16.Text.Trim() == "" || textBox17.Text.Trim() == "" || textBox18.Text.Trim() == "" || textBox20.Text.Trim() == "")
            {
                MessageBox.Show("Lütfen tablodan bir kayıt seç ve gerekli alanları doldur.");
                return;
            }

            try
            {
                object eposta = DBNull.Value;
                if (textBox19.Text.Trim() != "")
                {
                    eposta = textBox19.Text.Trim();
                }

                Baglanti.Calistir(
                    "sp_MusteriGuncelle",
                    new SqlParameter("@Musteri_Id", Convert.ToInt32(textBox16.Text)),
                    new SqlParameter("@Ad_Soyad", textBox17.Text.Trim()),
                    new SqlParameter("@Telefon", textBox18.Text.Trim()),
                    new SqlParameter("@Eposta", eposta),
                    new SqlParameter("@Adres", textBox20.Text.Trim()));

                ListeleMusteriler();
                TemizleMusteriler();
            }
            catch (Exception ex)
            {
                MessageBox.Show("Hata: " + ex.Message);
            }
        }

        private void button19_Click(object sender, EventArgs e)
        {
            if (textBox16.Text.Trim() == "")
            {
                MessageBox.Show("Lütfen tablodan bir kayıt seç.");
                return;
            }

            if (MessageBox.Show("Bu müşteriyi silmek istiyor musun?", "Onay", MessageBoxButtons.YesNo, MessageBoxIcon.Question) != DialogResult.Yes)
            {
                return;
            }

            try
            {
                Baglanti.Calistir(
                    "sp_MusteriSil",
                    new SqlParameter("@Musteri_Id", Convert.ToInt32(textBox16.Text)));

                ListeleMusteriler();
                TemizleMusteriler();
            }
            catch (Exception ex)
            {
                MessageBox.Show("Hata: " + ex.Message);
            }
        }

        private void button20_Click(object sender, EventArgs e)
        {
            TemizleMusteriler();
        }

        private void ListeleSiparisler()
        {
            dataGridView5.DataSource = Baglanti.TabloGetir("sp_SiparisleriListele");
        }

        private void TemizleSiparisler()
        {
            textBox21.Text = "";
            textBox22.Text = "";
            textBox23.Text = "";
            textBox24.Text = "";
            textBox25.Text = "";
            textBox26.Text = "";
            textBox27.Text = "";
            textBox28.Text = "";
            textBox29.Text = "";
        }

        private void dataGridView5_CellClick(object sender, DataGridViewCellEventArgs e)
        {
            if (e.RowIndex < 0)
            {
                return;
            }

            textBox21.Text = dataGridView5.Rows[e.RowIndex].Cells["Siparis_Id"].Value.ToString();
            textBox22.Text = dataGridView5.Rows[e.RowIndex].Cells["Musteri_Id"].Value.ToString();
            textBox23.Text = dataGridView5.Rows[e.RowIndex].Cells["Urun_Id"].Value.ToString();
            textBox24.Text = dataGridView5.Rows[e.RowIndex].Cells["Siparis_Tarihi"].Value.ToString();
            textBox25.Text = dataGridView5.Rows[e.RowIndex].Cells["Teslim_Etkinlik_Tarihi"].Value.ToString();
            textBox26.Text = dataGridView5.Rows[e.RowIndex].Cells["Teslim_Adresi"].Value.ToString();
            textBox27.Text = dataGridView5.Rows[e.RowIndex].Cells["Kart_Notu"].Value.ToString();
            textBox28.Text = dataGridView5.Rows[e.RowIndex].Cells["Adet"].Value.ToString();
            textBox29.Text = dataGridView5.Rows[e.RowIndex].Cells["Durum"].Value.ToString();
        }

        private void button21_Click(object sender, EventArgs e)
        {
            if (textBox22.Text.Trim() == "" || textBox23.Text.Trim() == "" || textBox25.Text.Trim() == "" || textBox26.Text.Trim() == "" || textBox28.Text.Trim() == "" || textBox29.Text.Trim() == "")
            {
                MessageBox.Show("Müşteri ID, ürün ID, teslim tarihi, teslim adresi, adet ve durum boş olamaz.");
                return;
            }

            try
            {
                object siparisTarihi = DBNull.Value;
                if (textBox24.Text.Trim() != "")
                {
                    siparisTarihi = DateTime.Parse(textBox24.Text.Trim());
                }

                object kartNotu = DBNull.Value;
                if (textBox27.Text.Trim() != "")
                {
                    kartNotu = textBox27.Text.Trim();
                }

                Baglanti.Calistir(
                    "sp_SiparisEkle",
                    new SqlParameter("@Musteri_Id", Convert.ToInt32(textBox22.Text)),
                    new SqlParameter("@Urun_Id", Convert.ToInt32(textBox23.Text)),
                    new SqlParameter("@Siparis_Tarihi", siparisTarihi),
                    new SqlParameter("@Teslim_Etkinlik_Tarihi", DateTime.Parse(textBox25.Text.Trim())),
                    new SqlParameter("@Teslim_Adresi", textBox26.Text.Trim()),
                    new SqlParameter("@Kart_Notu", kartNotu),
                    new SqlParameter("@Adet", Convert.ToInt32(textBox28.Text)),
                    new SqlParameter("@Durum", textBox29.Text.Trim()));

                ListeleSiparisler();
                ListeleUrunler();
                TemizleSiparisler();
            }
            catch (Exception ex)
            {
                MessageBox.Show("Hata: " + ex.Message);
            }
        }

        private void button22_Click(object sender, EventArgs e)
        {
            try
            {
                ListeleSiparisler();
            }
            catch (Exception ex)
            {
                MessageBox.Show("Hata: " + ex.Message);
            }
        }

        private void button23_Click(object sender, EventArgs e)
        {
            if (textBox21.Text.Trim() == "" || textBox22.Text.Trim() == "" || textBox23.Text.Trim() == "" || textBox24.Text.Trim() == "" || textBox25.Text.Trim() == "" || textBox26.Text.Trim() == "" || textBox28.Text.Trim() == "" || textBox29.Text.Trim() == "")
            {
                MessageBox.Show("Lütfen tablodan bir kayıt seç ve gerekli alanları doldur.");
                return;
            }

            try
            {
                object kartNotu = DBNull.Value;
                if (textBox27.Text.Trim() != "")
                {
                    kartNotu = textBox27.Text.Trim();
                }

                Baglanti.Calistir(
                    "sp_SiparisGuncelle",
                    new SqlParameter("@Siparis_Id", Convert.ToInt32(textBox21.Text)),
                    new SqlParameter("@Musteri_Id", Convert.ToInt32(textBox22.Text)),
                    new SqlParameter("@Urun_Id", Convert.ToInt32(textBox23.Text)),
                    new SqlParameter("@Siparis_Tarihi", DateTime.Parse(textBox24.Text.Trim())),
                    new SqlParameter("@Teslim_Etkinlik_Tarihi", DateTime.Parse(textBox25.Text.Trim())),
                    new SqlParameter("@Teslim_Adresi", textBox26.Text.Trim()),
                    new SqlParameter("@Kart_Notu", kartNotu),
                    new SqlParameter("@Adet", Convert.ToInt32(textBox28.Text)),
                    new SqlParameter("@Durum", textBox29.Text.Trim()));

                ListeleSiparisler();
                TemizleSiparisler();
            }
            catch (Exception ex)
            {
                MessageBox.Show("Hata: " + ex.Message);
            }
        }

        private void button24_Click(object sender, EventArgs e)
        {
            if (textBox21.Text.Trim() == "")
            {
                MessageBox.Show("Lütfen tablodan bir kayıt seç.");
                return;
            }

            if (MessageBox.Show("Bu siparişi silmek istiyor musun?", "Onay", MessageBoxButtons.YesNo, MessageBoxIcon.Question) != DialogResult.Yes)
            {
                return;
            }

            try
            {
                Baglanti.Calistir(
                    "sp_SiparisSil",
                    new SqlParameter("@Siparis_Id", Convert.ToInt32(textBox21.Text)));

                ListeleSiparisler();
                ListeleUrunler();
                TemizleSiparisler();
            }
            catch (Exception ex)
            {
                MessageBox.Show("Hata: " + ex.Message);
            }
        }

        private void button25_Click(object sender, EventArgs e)
        {
            TemizleSiparisler();
        }

        private void ListeleSatislar()
        {
            dataGridView6.DataSource = Baglanti.TabloGetir("sp_SatislariListele");
        }

        private void TemizleSatislar()
        {
            textBox30.Text = "";
            textBox31.Text = "";
            textBox32.Text = "";
            textBox33.Text = "";
            textBox34.Text = "";
        }

        private void dataGridView6_CellClick(object sender, DataGridViewCellEventArgs e)
        {
            if (e.RowIndex < 0)
            {
                return;
            }

            textBox30.Text = dataGridView6.Rows[e.RowIndex].Cells["Satis_Id"].Value.ToString();
            textBox31.Text = dataGridView6.Rows[e.RowIndex].Cells["Siparis_Id"].Value.ToString();
            textBox32.Text = dataGridView6.Rows[e.RowIndex].Cells["Satis_Tarihi"].Value.ToString();
            textBox33.Text = dataGridView6.Rows[e.RowIndex].Cells["Toplam_Tutar"].Value.ToString();
            textBox34.Text = dataGridView6.Rows[e.RowIndex].Cells["Odeme_Yöntemi"].Value.ToString();
        }

        private void button26_Click(object sender, EventArgs e)
        {
            if (textBox31.Text.Trim() == "" || textBox33.Text.Trim() == "" || textBox34.Text.Trim() == "")
            {
                MessageBox.Show("Sipariş ID, toplam tutar ve ödeme yöntemi boş olamaz.");
                return;
            }

            try
            {
                object satisTarihi = DBNull.Value;
                if (textBox32.Text.Trim() != "")
                {
                    satisTarihi = DateTime.Parse(textBox32.Text.Trim());
                }

                Baglanti.Calistir(
                    "sp_SatisEkle",
                    new SqlParameter("@Siparis_Id", Convert.ToInt32(textBox31.Text)),
                    new SqlParameter("@Satis_Tarihi", satisTarihi),
                    new SqlParameter("@Toplam_Tutar", Convert.ToDecimal(textBox33.Text)),
                    new SqlParameter("@Odeme_Yöntemi", textBox34.Text.Trim()));

                ListeleSatislar();
                ListeleSiparisler();
                TemizleSatislar();
            }
            catch (Exception ex)
            {
                MessageBox.Show("Hata: " + ex.Message);
            }
        }

        private void button27_Click(object sender, EventArgs e)
        {
            try
            {
                ListeleSatislar();
            }
            catch (Exception ex)
            {
                MessageBox.Show("Hata: " + ex.Message);
            }
        }

        private void button28_Click(object sender, EventArgs e)
        {
            if (textBox30.Text.Trim() == "" || textBox31.Text.Trim() == "" || textBox32.Text.Trim() == "" || textBox33.Text.Trim() == "" || textBox34.Text.Trim() == "")
            {
                MessageBox.Show("Lütfen tablodan bir kayıt seç ve gerekli alanları doldur.");
                return;
            }

            try
            {
                Baglanti.Calistir(
                    "sp_SatisGuncelle",
                    new SqlParameter("@Satis_Id", Convert.ToInt32(textBox30.Text)),
                    new SqlParameter("@Siparis_Id", Convert.ToInt32(textBox31.Text)),
                    new SqlParameter("@Satis_Tarihi", DateTime.Parse(textBox32.Text.Trim())),
                    new SqlParameter("@Toplam_Tutar", Convert.ToDecimal(textBox33.Text)),
                    new SqlParameter("@Odeme_Yöntemi", textBox34.Text.Trim()));

                ListeleSatislar();
                TemizleSatislar();
            }
            catch (Exception ex)
            {
                MessageBox.Show("Hata: " + ex.Message);
            }
        }

        private void button29_Click(object sender, EventArgs e)
        {
            if (textBox30.Text.Trim() == "")
            {
                MessageBox.Show("Lütfen tablodan bir kayıt seç.");
                return;
            }

            if (MessageBox.Show("Bu satışı silmek istiyor musun?", "Onay", MessageBoxButtons.YesNo, MessageBoxIcon.Question) != DialogResult.Yes)
            {
                return;
            }

            try
            {
                Baglanti.Calistir(
                    "sp_SatisSil",
                    new SqlParameter("@Satis_Id", Convert.ToInt32(textBox30.Text)));

                ListeleSatislar();
                TemizleSatislar();
            }
            catch (Exception ex)
            {
                MessageBox.Show("Hata: " + ex.Message);
            }
        }

        private void button30_Click(object sender, EventArgs e)
        {
            TemizleSatislar();
        }

        private void button31_Click(object sender, EventArgs e)
        {
            Ara();
        }

        private void button32_Click(object sender, EventArgs e)
        {
            textBox35.Text = "";
            comboBox1.SelectedIndex = 0;
            dataGridView7.DataSource = null;
            label37.Text = "Aranacak kelimeyi yazıp Ara butonuna bas.";
            textBox35.Focus();
        }

        private void textBox35_KeyDown(object sender, KeyEventArgs e)
        {
            if (e.KeyCode == Keys.Enter)
            {
                e.SuppressKeyPress = true;
                Ara();
            }
        }

        private void Ara()
        {
            string kelime = textBox35.Text.Trim();
            if (kelime == "")
            {
                MessageBox.Show("Aranacak kelimeyi yaz.", "Arama", MessageBoxButtons.OK, MessageBoxIcon.Information);
                textBox35.Focus();
                return;
            }

            string tur = "Tümü";
            if (comboBox1.SelectedItem != null)
            {
                tur = comboBox1.SelectedItem.ToString();
            }

            try
            {
                dataGridView7.DataSource = Baglanti.TabloGetir(
                    "sp_GenelArama",
                    new SqlParameter("@Arama", kelime),
                    new SqlParameter("@Tur", tur));

                int adet = dataGridView7.Rows.Count;
                if (adet == 0)
                {
                    label37.Text = "Sonuç bulunamadı: \"" + kelime + "\"";
                }
                else
                {
                    label37.Text = adet + " sonuç bulundu: \"" + kelime + "\"";
                }

                AramaKolonlariniAyarla();
            }
            catch (Exception ex)
            {
                MessageBox.Show("Hata: " + ex.Message);
            }
        }

        private void AramaKolonlariniAyarla()
        {
            if (dataGridView7.Columns["Tur"] != null)
            {
                dataGridView7.Columns["Tur"].FillWeight = 90F;
            }
            if (dataGridView7.Columns["Kayit_Id"] != null)
            {
                dataGridView7.Columns["Kayit_Id"].FillWeight = 55F;
            }
            if (dataGridView7.Columns["Baslik"] != null)
            {
                dataGridView7.Columns["Baslik"].FillWeight = 170F;
            }
            if (dataGridView7.Columns["Detay"] != null)
            {
                dataGridView7.Columns["Detay"].FillWeight = 250F;
            }
        }
    }
}
