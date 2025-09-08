//
//  MusicaViewController.m
//  SabiasQue1
//
//  Created by Benjamin Rojo on 08/09/25.
//

#import "PreguntaViewController.h"

@interface PreguntaViewController ()

// Conexiones con las etiquetas del storyboard
@property (weak, nonatomic) IBOutlet UILabel *tituloLabel;
@property (weak, nonatomic) IBOutlet UILabel *preguntaLabel;
@property (weak, nonatomic) IBOutlet UILabel *respuestaLabel;

// Datos: preguntas y respuestas de Música Pop
@property (strong, nonatomic) NSArray<NSDictionary *> *preguntas;
@property (nonatomic) NSInteger indiceActual;

@end

@implementation PreguntaViewController

- (void)viewDidLoad {
    [super viewDidLoad];

    // Configurar títulos
    self.tituloLabel.text = @"Música Pop";

    // IMPORTANTES para texto largo (por si el storyboard no lo tiene):
    self.preguntaLabel.numberOfLines = 0;
    self.preguntaLabel.lineBreakMode = NSLineBreakByWordWrapping;
    self.preguntaLabel.textAlignment = NSTextAlignmentCenter;

    self.respuestaLabel.numberOfLines = 0;
    self.respuestaLabel.lineBreakMode = NSLineBreakByWordWrapping;
    self.respuestaLabel.textAlignment = NSTextAlignmentCenter;

    // Datos
    self.preguntas = @[
        @{
            @"pregunta": @"¿Cuándo se comprometió Taylor Swift?",
            @"respuesta": @"Se comprometió el 26 de agosto de 2025 y lo anunció en redes sociales."
        },
        @{
            @"pregunta": @"¿Dónde se grabó el video musical de Lady Gaga “The Dead Dance”?",
            @"respuesta": @"En la Isla de las Muñecas en Xochimilco, Ciudad de México."
        },
        @{
            @"pregunta": @"¿Quién es considerado el Rey del Pop?",
            @"respuesta": @"Michael Jackson, por su enorme influencia en la música y en la cultura."
        }
    ];

    // Empezar por la primera
    self.indiceActual = 0;
    [self mostrarPreguntaActual];
}

// Asegura que el ajuste de líneas considere el ancho real del label
- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    self.preguntaLabel.preferredMaxLayoutWidth = CGRectGetWidth(self.preguntaLabel.bounds);
    self.respuestaLabel.preferredMaxLayoutWidth = CGRectGetWidth(self.respuestaLabel.bounds);
}

// Botón: Siguiente Pregunta
- (IBAction)siguientePreguntaTapped:(UIButton *)sender {
    self.indiceActual++;
    if (self.indiceActual >= self.preguntas.count) {
        self.indiceActual = 0; // vuelve al inicio
    }
    [self mostrarPreguntaActual];
}

// Mostrar pregunta y respuesta actuales
- (void)mostrarPreguntaActual {
    NSDictionary *item = self.preguntas[self.indiceActual];
    self.preguntaLabel.text  = item[@"pregunta"];
    self.respuestaLabel.text = item[@"respuesta"];
}

@end
