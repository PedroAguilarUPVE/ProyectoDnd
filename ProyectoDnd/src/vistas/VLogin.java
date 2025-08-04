package vistas;

import java.awt.BorderLayout;
import java.awt.FlowLayout;
import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;
import java.util.Locale;

import javax.swing.JButton;
import javax.swing.JDialog;
import javax.swing.JPanel;
import javax.swing.border.EmptyBorder;

import controladores.CLogin;
import modelos.OLogin;

import javax.swing.JLabel;
import javax.swing.JOptionPane;
import javax.swing.JTextField;

public class VLogin extends JDialog {

	private static final long serialVersionUID = 1L;
	private final JPanel contentPanel = new JPanel();
	private JTextField textUsuario;
	private JTextField textPassword;
	private JButton btnLogin;
	private JButton btnCrearUsuario;
	private JButton btnCerrar;
	public OLogin login;

	/**
	 * Launch the application.
	 */
	/*
	public static void main(String[] args) {
		try {
			Login dialog = new Login(null, rootPaneCheckingEnabled, locale);
			dialog.setDefaultCloseOperation(JDialog.DISPOSE_ON_CLOSE);
			dialog.setVisible(true);
		} catch (Exception e) {
			e.printStackTrace();
		}
	}
	*/

	/**
	 * Create the dialog.
	 * 
	 * @param idioma
	 * @param b
	 * @param menu
	 */
	public VLogin (Menu menu, boolean modal, Locale idioma) {
		super(menu, true);// se inicializa el constructor super
		setDefaultCloseOperation(JDialog.DISPOSE_ON_CLOSE);
		// super(null, true);
		setBounds(100, 100, 450, 300);
		getContentPane().setLayout(new BorderLayout());
		contentPanel.setBorder(new EmptyBorder(5, 5, 5, 5));
		getContentPane().add(contentPanel, BorderLayout.CENTER);
		contentPanel.setLayout(null);

		JLabel lblLogin = new JLabel("dicLogin");
		lblLogin.setBounds(180, 10, 45, 13);
		contentPanel.add(lblLogin);

		JLabel lblUsuario = new JLabel("dicUsuario");
		lblUsuario.setBounds(10, 40, 75, 13);
		contentPanel.add(lblUsuario);

		textUsuario = new JTextField();
		textUsuario.setBounds(130, 37, 96, 19);
		contentPanel.add(textUsuario);
		textUsuario.setColumns(10);

		textPassword = new JTextField();
		textPassword.setColumns(10);
		textPassword.setBounds(130, 66, 96, 19);
		contentPanel.add(textPassword);

		JLabel lblPassword = new JLabel("dicClave");
		lblPassword.setBounds(10, 69, 75, 13);
		contentPanel.add(lblPassword);
		{
			JPanel buttonPane = new JPanel();
			buttonPane.setLayout(new FlowLayout(FlowLayout.RIGHT));
			getContentPane().add(buttonPane, BorderLayout.SOUTH);

			btnCrearUsuario = new JButton("Crear Usuario");
			btnCrearUsuario.setActionCommand("OK");
			buttonPane.add(btnCrearUsuario);
			{
				btnLogin = new JButton("Iniciar Sesion");
				btnLogin.setActionCommand("OK");
				buttonPane.add(btnLogin);
				getRootPane().setDefaultButton(btnLogin);
			}
			{
				btnCerrar = new JButton("Cancel");
				btnCerrar.setActionCommand("Cancel");
				buttonPane.add(btnCerrar);
			}
		}
		
		ManejadorBoton EscuchadorBoton = new ManejadorBoton();
		btnCerrar.addActionListener(EscuchadorBoton);
		btnLogin.addActionListener(EscuchadorBoton);

	}

	/**
	 * Crear la clase ManejadorBoton implementando ActionListener para llevar
	 * control de los botones Controla los eventos al precionar cada boton
	 */
	private class ManejadorBoton implements ActionListener {
		@Override
		public void actionPerformed(ActionEvent e) {
			if (e.getSource().equals(btnCerrar)) {
				VLogin.this.dispose();
			}
			if (e.getSource().equals(btnLogin)) {
				IniciarSesion();
				
			}
		}
	}

	/**
	 * 
	 */
	private void IniciarSesion() {
		// TODO Auto-generated method stub
		String nombreUsuario = textUsuario.getText();
		String password = textPassword.getText();
		login = new OLogin();
		login = CLogin.IniciarSesion(nombreUsuario,password);
		
		if (login.getId_login() == -1) {
			JOptionPane.showMessageDialog(null, "Error el nombre de usuario o contraseña son incorrectos", "Error", JOptionPane.ERROR_MESSAGE);
			return;
		}
		VLogin.this.dispose();
		
	}

}
