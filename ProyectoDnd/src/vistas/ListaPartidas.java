package vistas;

import java.awt.EventQueue;
import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;
import java.util.Locale;

import javax.swing.JButton;
import javax.swing.JComboBox;
import javax.swing.JFrame;
import javax.swing.JLabel;
import javax.swing.JPanel;
import javax.swing.JTable;
import javax.swing.border.EmptyBorder;

import modelos.OLogin;

public class ListaPartidas extends JFrame {

	private static final long serialVersionUID = 1L;
	private JPanel contentPane;
	private JTable tablePersonajes;
	private JButton btnAbrir;
	private JLabel lblListaPartidas;
	private JLabel lblPersonajes;
	private JLabel lblPartidas;
	private JComboBox comboBoxPersonajes;
	private JButton btnCrear;
	private Locale Idioma;



	/**
	 * Create the frame.
	 * 
	 * @param idioma
	 * @param b
	 * @param menu
	 * @param login 
	 */
	public ListaPartidas(Menu menu, boolean b, Locale idioma, OLogin login) {
		this.Idioma = idioma;
		setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);
		setBounds(100, 100, 450, 300);
		contentPane = new JPanel();
		contentPane.setBorder(new EmptyBorder(5, 5, 5, 5));

		setContentPane(contentPane);
		contentPane.setLayout(null);

		lblPartidas = new JLabel("dicPartidas");
		lblPartidas.setBounds(180, 10, 80, 20);
		contentPane.add(lblPartidas);

		lblListaPartidas = new JLabel("dicPartidas");
		lblListaPartidas.setBounds(10, 40, 60, 20);
		contentPane.add(lblListaPartidas);

		comboBoxPersonajes = new JComboBox();
		comboBoxPersonajes.setBounds(80, 40, 120, 20);
		contentPane.add(comboBoxPersonajes);

		lblPersonajes = new JLabel("dicPersonajes");
		lblPersonajes.setBounds(10, 70, 60, 20);
		contentPane.add(lblPersonajes);

		btnAbrir = new JButton("New button");
		btnAbrir.setBounds(320, 210, 90, 20);
		contentPane.add(btnAbrir);

		btnCrear = new JButton("New button");
		btnCrear.setBounds(220, 210, 90, 20);
		contentPane.add(btnCrear);

		tablePersonajes = new JTable();
		tablePersonajes.setBounds(10, 100, 400, 100);
		contentPane.add(tablePersonajes);
		
		ManejadorBoton EscuchadorBoton = new ManejadorBoton();
		btnCrear.addActionListener(EscuchadorBoton);
		btnAbrir.addActionListener(EscuchadorBoton);
		
		
	}

	/**
	 * Crear la clase ManejadorBoton implementando ActionListener para llevar
	 * control de los botones Controla los eventos al precionar cada boton
	 */
	private class ManejadorBoton implements ActionListener {
		@Override
		public void actionPerformed(ActionEvent e) {
			if (e.getSource().equals(btnCrear)) {
				if (e.getSource().equals(btnCrear)) {
					CrearPartida Partidas = new CrearPartida(ListaPartidas.this, true, Idioma);
					Partidas.setVisible(true);
				}
			}
		}
	}
}
