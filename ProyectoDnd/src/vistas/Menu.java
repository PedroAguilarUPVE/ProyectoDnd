package vistas;

import java.awt.EventQueue;
import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;
import java.util.Locale;
import java.util.ResourceBundle;

import javax.swing.ButtonGroup;
import javax.swing.JButton;
import javax.swing.JFrame;
import javax.swing.JLabel;
import javax.swing.JPanel;
import javax.swing.JRadioButton;
import javax.swing.border.EmptyBorder;

import modelos.OLogin;

/**
 * Clase Menu es la ventana principal a ejecutarse al iniciar el proyecto
 */
public class Menu extends JFrame {

	private static final long serialVersionUID = 1L;
	private JPanel contentPane;
	private JLabel lblTituloMenu;
	private JButton btnPersonajes;
	private JButton btnCrearClases;
	public CrearPersonaje Personaje;
	public CrearClases Clases;

	private Locale Idioma;
	private ResourceBundle et;
	private JButton btnTablas;
	private JButton btnCrearPartida;
	private JButton btnCrearRazas;
	private JButton btnCrearSubclases;
	private JRadioButton rdbtnIngles;
	private JRadioButton rdbtnEspanol;
	private ButtonGroup grupoIdioma = new ButtonGroup();
	private JLabel lblIdioma;
	private JButton btnLogin;
	private OLogin login;
	private boolean Ingreso = false;

	/**
	 * Metodo main Se ejecuta al iniciar la clase. Invoca al contructor de la
	 * ventana Menu
	 * 
	 * @param args
	 */
	public static void main(String[] args) {
		EventQueue.invokeLater(new Runnable() {
			public void run() {
				try {
					Menu frame = new Menu();
					frame.setVisible(true);
				} catch (Exception e) {
					e.printStackTrace();
				}
			}
		});
	}

	/**
	 * Constructor de la ventana Menu desde la cual se invocan al resto de ventanas
	 */
	public Menu() {
		Idioma = Locale.getDefault();
		// Idioma = new Locale("en", "US");

		et = ResourceBundle.getBundle("properties/dic", Idioma);

		setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);
		setBounds(100, 100, 450, 300);
		contentPane = new JPanel();
		contentPane.setBorder(new EmptyBorder(5, 5, 5, 5));
		setContentPane(contentPane);
		contentPane.setLayout(null);

		lblTituloMenu = new JLabel(et.getString("tituloMenu"));
		lblTituloMenu.setBounds(185, 10, 200, 13);
		contentPane.add(lblTituloMenu);

		btnPersonajes = new JButton(et.getString("hojaPersonaje"));
		btnPersonajes.setBounds(10, 75, 185, 20);
		contentPane.add(btnPersonajes);

		btnCrearRazas = new JButton(et.getString("crearRazas"));
		btnCrearRazas.setBounds(220, 105, 185, 20);
		contentPane.add(btnCrearRazas);

		btnCrearClases = new JButton(et.getString("crearClases"));
		btnCrearClases.setBounds(10, 105, 185, 20);
		contentPane.add(btnCrearClases);

		btnCrearSubclases = new JButton(et.getString("crearSubclases"));
		btnCrearSubclases.setBounds(10, 135, 185, 20);
		contentPane.add(btnCrearSubclases);

		btnTablas = new JButton(et.getString("VerTablas"));
		btnTablas.setBounds(220, 75, 185, 20);
		contentPane.add(btnTablas);

		btnCrearPartida = new JButton(et.getString("CrearPartida"));
		btnCrearPartida.setBounds(115, 167, 185, 20);
		contentPane.add(btnCrearPartida);

		rdbtnEspanol = new JRadioButton(et.getString("Espanol"));
		rdbtnEspanol.setBounds(120, 240, 120, 20);
		contentPane.add(rdbtnEspanol);
		grupoIdioma.add(rdbtnEspanol);

		rdbtnIngles = new JRadioButton(et.getString("Ingles"));
		rdbtnIngles.setBounds(260, 240, 120, 20);
		contentPane.add(rdbtnIngles);
		grupoIdioma.add(rdbtnIngles);

		lblIdioma = new JLabel(et.getString("Idioma"));
		lblIdioma.setBounds(20, 240, 80, 20);
		contentPane.add(lblIdioma);
		
		btnLogin = new JButton("dicLogin");
		btnLogin.setBounds(10, 197, 185, 20);
		contentPane.add(btnLogin);

		ManejadorBoton EscuchadorBotones = new ManejadorBoton();

		btnLogin.addActionListener(EscuchadorBotones);
		btnTablas.addActionListener(EscuchadorBotones);
		btnPersonajes.addActionListener(EscuchadorBotones);
		btnCrearClases.addActionListener(EscuchadorBotones);
		btnCrearRazas.addActionListener(EscuchadorBotones);
		btnCrearSubclases.addActionListener(EscuchadorBotones);
		btnCrearPartida.addActionListener(EscuchadorBotones);
		rdbtnEspanol.addActionListener(EscuchadorBotones);
		rdbtnIngles.addActionListener(EscuchadorBotones);

		ChecarIngreso();
	}

	/**
	 * Crear la clase ManejadorBoton implementando ActionListener para llevar
	 * control de los botones Controla los eventos al precionar cada boton
	 */
	private class ManejadorBoton implements ActionListener {
		@Override
		public void actionPerformed(ActionEvent e) {
			if (e.getSource().equals(btnPersonajes)) {
				CrearPersonaje Personaje = new CrearPersonaje(Menu.this, true, Idioma, 0,login);
				Personaje.setVisible(true);
			}
			if (e.getSource().equals(btnCrearClases)) {
				CrearClases Clases = new CrearClases(Menu.this, true, Idioma, 0,login);
				Clases.setVisible(true);
			}
			if (e.getSource().equals(btnCrearRazas)) {
				CrearRazas Razas = new CrearRazas(Menu.this, true, Idioma, 0,login);
				Razas.setVisible(true);
			}
			if (e.getSource().equals(btnCrearSubclases)) {
				CrearSubclases Subclases = new CrearSubclases(Menu.this, true, Idioma, 0,login);
				Subclases.setVisible(true);
			}

			if (e.getSource().equals(btnTablas)) {
				panelesJtables tablas = new panelesJtables(Menu.this, true, Idioma,login);
				tablas.setVisible(true);
			}
			if (e.getSource().equals(btnCrearPartida)) {
				ListaPartidas Partidas = new ListaPartidas(Menu.this, true, Idioma,login);
				Partidas.setVisible(true);
			}

			if (e.getSource().equals(rdbtnIngles)) {
				Idioma = new Locale("en", "US");
				ActualizarMenu(Idioma);
			}
			if (e.getSource().equals(rdbtnEspanol)) {
				Idioma = new Locale("es", "MX");
				ActualizarMenu(Idioma);
			}
			if (e.getSource().equals(btnLogin)) {
				VLogin nuevoLogin = new VLogin(Menu.this, true, Idioma);
				nuevoLogin.setVisible(true);
				login = nuevoLogin.login;
				System.out.println(login.getUsuario());
				Ingreso=(login.getId_login() != -1);
				ChecarIngreso();
			}
			
		}
	}

	public void ActualizarMenu(Locale idioma) {

		et = ResourceBundle.getBundle("properties/dic", idioma);
		// TODO Auto-generated method stub
		lblTituloMenu.setText(et.getString("tituloMenu"));
		btnPersonajes.setText(et.getString("hojaPersonaje"));
		btnCrearRazas.setText(et.getString("crearRazas"));
		btnCrearClases.setText(et.getString("crearClases"));
		btnCrearSubclases.setText(et.getString("crearSubclases"));
		btnTablas.setText(et.getString("VerTablas"));
		btnCrearPartida.setText(et.getString("CrearPartida"));
		rdbtnEspanol.setText(et.getString("Espanol"));
		rdbtnIngles.setText(et.getString("Ingles"));
		lblIdioma.setText(et.getString("Idioma") );

	}

	public void ChecarIngreso() {
		// TODO Auto-generated method stub
		btnCrearPartida.setEnabled(Ingreso);
		btnCrearClases.setEnabled(Ingreso);
		btnCrearRazas.setEnabled(Ingreso);
		btnCrearSubclases.setEnabled(Ingreso);
		btnPersonajes.setEnabled(Ingreso);
		btnTablas.setEnabled(Ingreso);
		
	}
	
	
	
}
