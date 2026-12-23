// ============================================================================
// LIVING PACIFIC BELÉM - MAQUETE 3D PARAMÉTRICA EM OPENSCAD
// ============================================================================
// Empreendimento: Living Pacific Belém (Grupo Cyrela / Living / Magik LZ)
// Referência: Folhetao_Pacific_25x33_cm_Final_compressed.pdf
// Escala: 1 unidade = 1 metro (1:1 em metros)
// Sistema de coordenadas aproximado (Norte ≈ +Y / Oeste ≈ -X):
//   - Leste (+X): Rua Visconde de Parnaíba (Acesso Principal)
//   - Oeste (-X): Rua Cajuru
//   - Sul   (-Y): Rua Passos (inclinação diagonal)
// Área aproximada do terreno: > 9.000 m²
// ============================================================================

/* [Configurações Gerais] */
mostrar_entorno_ruas   = true;   // Ruas Visconde de Parnaíba, Cajuru e Passos
mostrar_torres         = true;   // Torres residenciais completas
mostrar_pavimento_lazer = true;  // Embasamento, piscinas, quadras e pavilhões
mostrar_vegetacao      = true;   // Palmeiras, árvores floridas e cercas vivas
mostrar_detalhes_lazer = true;   // Mobiliário externo, redes, espreguiçadeiras, playground
mostrar_corte_fachada  = false;  // Se true, exibe apenas embasamento + 4 andares (vista maquete de lazer)

/* [Parâmetros das Torres] */
andares_torre_norte    = 24;     // [10:1:35] Número de pavimentos tipo - Torre Norte (Visconde de Parnaíba)
andares_torre_sul      = 24;     // [10:1:35] Número de pavimentos tipo - Torre Sul (Rua Passos)
pe_direito_tipo        = 2.85;   // Altura piso-a-piso do pavimento tipo (m)
pe_direito_terreo      = 4.80;   // Altura do embasamento / lobby (m)

/* [Qualidade de Renderização] */
$fn = 24;

// ============================================================================
// PALETA DE CORES (Inspirada no folheto: Oceano, Areia, Madeira, Cinza/Taupe)
// ============================================================================
c_asfalto      = [0.22, 0.23, 0.25];
c_calcada      = [0.76, 0.75, 0.72];
c_grama        = [0.28, 0.48, 0.24];
c_grama_escura = [0.20, 0.36, 0.17];
c_areia        = [0.89, 0.82, 0.68];
c_deck_madeira = [0.58, 0.41, 0.26];
c_madeira_escura = [0.36, 0.24, 0.15];
c_agua_piscina = [0.18, 0.68, 0.74, 0.82];
c_borda_piscina = [0.90, 0.89, 0.86];
c_quadra_saibro = [0.72, 0.34, 0.22];
c_linha_branca = [0.96, 0.96, 0.95];

c_portaria_cinza = [0.32, 0.33, 0.35];
c_bronze         = [0.46, 0.35, 0.23];
c_fachada_clara  = [0.88, 0.87, 0.84];
c_fachada_taupe  = [0.44, 0.39, 0.36];
c_fachada_media  = [0.68, 0.66, 0.63];
c_vidro          = [0.56, 0.70, 0.76, 0.62];
c_guarda_corpo   = [0.82, 0.83, 0.85];
c_cobertura_torre = [0.52, 0.52, 0.54];
c_tela_alambrado = [0.25, 0.26, 0.28, 0.38];

c_tronco         = [0.42, 0.31, 0.22];
c_copa_verde     = [0.22, 0.45, 0.18];
c_flor_rosa      = [0.88, 0.46, 0.58];
c_puff_verde     = [0.12, 0.48, 0.42];
c_estofado_claro = [0.92, 0.90, 0.85];

// ============================================================================
// CONTORNO DO TERRENO (> 9.000 m²) - Extraído da Implantação (pág. 29)
// ============================================================================
pontos_terreno = [
    [  0,  42],   // Canto Nordeste (Acesso Veículos - R. Visconde de Parnaíba)
    [  0, -48],   // Canto Sudeste (R. Visconde de Parnaíba x direção R. Passos)
    [-38, -58],   // Recuo inferior próximo ao Pacific Garden / Torre Sul
    [-46, -42],   // Encontro com a diagonal da Rua Passos
    [-92, -26],   // Pet Park ao longo da Rua Passos
    [-112, 16],   // Estacionamento / Acesso oeste - Rua Cajuru
    [-82,  26],   // Lateral oeste da quadra de tênis
    [-70,  42],   // Canto Noroeste (Beach Arena / Kids Arena)
    [-34,  48],   // Projeção norte
    [-18,  46]    // Fechamento norte próximo ao Mini Market
];

// ============================================================================
// MÓDULOS AUXILIARES
// ============================================================================

module prisma_poligono(pts, h, cor) {
    color(cor)
    linear_extrude(height = h)
    polygon(points = pts);
}

module arvore_palmeira(altura = 8.0, raio_copa = 2.6) {
    // Tronco levemente afinado
    color(c_tronco)
    cylinder(h = altura, r1 = 0.28, r2 = 0.16, $fn = 10);
    // Coroa de folhas
    translate([0, 0, altura])
    for (i = [0 : 7]) {
        rotate([0, 0, i * 45])
        rotate([28, 0, 0])
        color(c_copa_verde)
        scale([0.45, raio_copa, 0.18])
        translate([0, 0.5, 0])
        sphere(r = 1, $fn = 10);
    }
}

module arvore_florida(altura = 5.5, raio_copa = 2.2) {
    color(c_tronco)
    cylinder(h = altura * 0.55, r1 = 0.20, r2 = 0.12, $fn = 8);
    color(c_flor_rosa) {
        translate([0, 0, altura * 0.70]) sphere(r = raio_copa * 0.72, $fn = 12);
        translate([0.8, 0.6, altura * 0.65]) sphere(r = raio_copa * 0.52, $fn = 10);
        translate([-0.7, 0.5, altura * 0.68]) sphere(r = raio_copa * 0.50, $fn = 10);
        translate([0.2, -0.7, altura * 0.62]) sphere(r = raio_copa * 0.48, $fn = 10);
    }
}

module cerca_viva(comprimento, espessura = 0.9, altura = 2.0) {
    color(c_grama_escura)
    translate([-comprimento/2, -espessura/2, 0])
    cube([comprimento, espessura, altura]);
}

module espreguicadeira(cor_estofado = c_estofado_claro) {
    color(c_deck_madeira)
    cube([0.75, 1.90, 0.30]);
    color(cor_estofado) {
        translate([0.04, 0.05, 0.30]) cube([0.67, 1.25, 0.08]);
        translate([0.04, 1.32, 0.30])
        rotate([24, 0, 0])
        cube([0.67, 0.58, 0.08]);
    }
}

module pergola_cabana(larg = 2.8, prof = 2.8, alt = 2.5) {
    color(c_bronze) {
        for (x = [0, larg - 0.12], y = [0, prof - 0.12])
            translate([x, y, 0]) cube([0.12, 0.12, alt]);
        translate([0, 0, alt]) cube([larg, 0.12, 0.14]);
        translate([0, prof - 0.12, alt]) cube([larg, 0.12, 0.14]);
        translate([0, 0, alt]) cube([0.12, prof, 0.14]);
        translate([larg - 0.12, 0, alt]) cube([0.12, prof, 0.14]);
    }
    // Ripas / cobertura de tecido claro
    color([0.92, 0.89, 0.82, 0.9])
    translate([0.12, 0.12, alt + 0.04])
    cube([larg - 0.24, prof - 0.24, 0.06]);
    // Espreguiçadeiras duplas internas
    translate([0.35, 0.45, 0]) espreguicadeira();
    translate([1.65, 0.45, 0]) espreguicadeira();
}

module guarda_corpo_varanda(comprimento, alt = 1.10) {
    color(c_guarda_corpo) {
        // Corrimão superior e inferior
        translate([0, 0, alt - 0.05]) cube([comprimento, 0.06, 0.05]);
        translate([0, 0, 0.08]) cube([comprimento, 0.04, 0.04]);
        // Montantes verticais
        for (x = [0 : 1.0 : comprimento]) {
            translate([x, 0.01, 0]) cube([0.04, 0.04, alt]);
        }
    }
    // Vidro sutil
    color(c_vidro)
    translate([0, 0.02, 0.10])
    cube([comprimento, 0.02, alt - 0.16]);
}

// ============================================================================
// 1. ENTORNO URBANO: RUAS E CALÇADAS
// ============================================================================
module entorno_ruas() {
    // Rua Visconde de Parnaíba (Leste, +X)
    color(c_asfalto)
    translate([5, -80, -0.25]) cube([14, 150, 0.20]);
    color(c_calcada)
    translate([0, -75, -0.10]) cube([5, 140, 0.18]);

    // Rua Cajuru (Oeste, -X)
    color(c_asfalto)
    translate([-130, -5, -0.25]) cube([14, 75, 0.20]);
    color(c_calcada)
    translate([-116, -5, -0.10]) cube([5, 75, 0.18]);

    // Rua Passos (Sul, diagonal)
    translate([-105, -36, -0.25])
    rotate([0, 0, -21]) {
        color(c_asfalto) cube([85, 12, 0.20]);
        color(c_calcada) translate([0, 12, 0.15]) cube([85, 3.8, 0.18]);
    }
}

// ============================================================================
// 2. TERRENO E PISOS BASE
// ============================================================================
module terreno_base() {
    // Laje principal do terreno gramado
    prisma_poligono(pontos_terreno, 0.05, c_grama);

    // Pátio de circulação em pedra clara / passeio central (Eixo Norte-Sul e Leste-Oeste)
    color(c_calcada) {
        // Eixo central entre Portaria/Torre Norte e Complexo Esportivo
        translate([-46, -2, 0.05]) cube([42, 6, 0.06]);
        // Eixo transversal frente ao Lobby e Piscina
        translate([-18, -32, 0.05]) cube([16, 72, 0.06]);
        // Estacionamento / pátio de serviço Oeste (Rua Cajuru)
        translate([-108, -14, 0.05]) cube([36, 30, 0.06]);
    }
    // Vagas demarcadas no pátio oeste
    color(c_linha_branca)
    for (x = [-105 : 2.8 : -75]) {
        translate([x, -12, 0.12]) cube([0.10, 5.2, 0.02]);
        translate([x, 8, 0.12]) cube([0.10, 5.2, 0.02]);
    }
}

// ============================================================================
// 3. PORTARIA E ACESSOS (Itens 1, 2 e 3 - Baseado na pág. 13)
// ============================================================================
module portaria_principal() {
    translate([-1.5, 16, 0.05]) {
        // Volume monumental da portaria (cinza escuro com molduras)
        color(c_portaria_cinza)
        translate([-6.5, -14, 0]) cube([6.5, 28, 6.2]);

        // Relevo/moldura frontal (pilastras verticais características da pág. 13)
        color(c_fachada_media) {
            for (y = [-13.8, -12.6, -11.4, -3.2, -2.0, 4.2, 5.4, 12.2, 13.4]) {
                translate([-0.2, y, 0.0]) cube([0.65, 0.55, 6.2]);
            }
            // Platibanda superior / cornija
            translate([-0.3, -14.2, 5.5]) cube([0.85, 28.4, 0.7]);
            // Painel rebaixado sobre vitrine direita
            translate([0.05, 5.6, 3.6]) cube([0.35, 6.4, 1.65]);
            // Painel rebaixado esquerdo
            translate([0.05, -11.2, 3.6]) cube([0.35, 7.6, 1.65]);
        }

        // Marquise metálica bronze sobre Acesso Social (2)
        color(c_bronze)
        translate([0.1, -2.4, 3.35]) cube([3.2, 6.8, 0.45]);

        // Esquadrias de vidro (Lobby e Portaria)
        color(c_vidro) {
            translate([0.02, -2.0, 0.15]) cube([0.12, 6.0, 3.2]);
            translate([0.02, 5.6, 0.15]) cube([0.12, 6.4, 3.1]);
            translate([0.02, -11.2, 0.15]) cube([0.12, 7.6, 3.1]);
        }

        // Montantes metálicos bronze das esquadrias
        color(c_bronze)
        for (y = [-2.0 : 1.5 : 4.0]) translate([0.06, y, 0.15]) cube([0.14, 0.08, 3.2]);
        for (y = [5.6 : 1.6 : 12.0]) translate([0.06, y, 0.15]) cube([0.14, 0.08, 3.1]);

        // Escadaria frontal e rampa de acessibilidade
        color(c_calcada) {
            for (d = [0 : 3]) {
                translate([0.4 + d * 0.45, -1.6, 0.0]) cube([0.48, 3.6, 0.16 * (4 - d)]);
            }
            // Rampa lateral
            translate([1.8, 4.5, 0])
            rotate([0, 7, 0])
            cube([4.8, 1.6, 0.25]);
        }
        // Corrimãos da escada/rampa
        color(c_guarda_corpo) {
            translate([0.4, -1.65, 0.85]) rotate([0, 18, 0]) cube([2.1, 0.06, 0.06]);
            translate([0.4,  2.00, 0.85]) rotate([0, 18, 0]) cube([2.1, 0.06, 0.06]);
        }
    }

    // Item 1: Acesso de Veículos (Pórtico norte-leste)
    translate([-10, 36, 0.05]) {
        color(c_asfalto) cube([10, 7.5, 0.08]);
        color(c_portaria_cinza) {
            translate([8.5, -0.5, 0]) cube([1.2, 8.5, 4.2]);
            translate([8.2, 0.0, 3.6]) cube([2.2, 7.5, 0.5]);
        }
        // Cancela / gradil
        color(c_bronze)
        translate([9.4, 0.6, 1.0]) cube([0.12, 6.2, 0.12]);
    }
}

// ============================================================================
// 4. TORRE RESIDENCIAL PARAMÉTRICA (Estilo Living Pacific: Taupe + Off-White)
// ============================================================================
module pavimento_tipo(larg, prof, h, cor_banda = c_fachada_clara) {
    // Núcleo principal do pavimento
    color(cor_banda)
    translate([-larg/2, -prof/2, 0]) cube([larg, prof, h - 0.18]);

    // Faixas escuras taupe verticais / reentrâncias laterais (pág. 13 e 20)
    color(c_fachada_taupe) {
        translate([-larg/2 - 0.05, -prof/2 + 2.2, 0]) cube([larg + 0.10, 3.4, h - 0.18]);
        translate([-larg/2 + 3.0, -prof/2 - 0.05, 0]) cube([3.8, prof + 0.10, h - 0.18]);
    }

    // Laje projetada (friso horizontal)
    color(c_fachada_clara)
    translate([-larg/2 - 0.15, -prof/2 - 0.15, h - 0.22])
    cube([larg + 0.30, prof + 0.30, 0.22]);

    // Varandas frontais (Leste e Oeste)
    for (lado = [-1, 1]) {
        translate([lado * (larg/2 + 0.85) - 0.85, -prof/2 + 1.4, 0]) {
            // Piso da varanda
            color(c_fachada_clara)
            cube([1.7, 5.2, 0.20]);
            // Guarda-corpo
            translate([lado == 1 ? 1.62 : 0.02, 0, 0.20])
            rotate([0, 0, 90])
            guarda_corpo_varanda(5.2, 1.05);
        }
        translate([lado * (larg/2 + 0.85) - 0.85, prof/2 - 6.6, 0]) {
            color(c_fachada_clara)
            cube([1.7, 5.2, 0.20]);
            translate([lado == 1 ? 1.62 : 0.02, 0, 0.20])
            rotate([0, 0, 90])
            guarda_corpo_varanda(5.2, 1.05);
        }
    }

    // Janelas escuras dos quartos (fachada Sul e Norte)
    color(c_vidro) {
        for (x = [-larg/2 + 1.6, -larg/2 + 7.2, larg/2 - 4.2]) {
            translate([x, -prof/2 - 0.08, 0.90]) cube([2.4, 0.08, 1.35]);
            translate([x,  prof/2,        0.90]) cube([2.4, 0.08, 1.35]);
        }
    }
}

module torre_residencial(larg = 24, prof = 16, num_andares = 24, pos_x = 0, pos_y = 0, rot_z = 0) {
    andares_render = mostrar_corte_fachada ? min(4, num_andares) : num_andares;

    translate([pos_x, pos_y, 0.05])
    rotate([0, 0, rot_z]) {
        // Embasamento / Térreo (Lobby, Salões, Coworking, Fitness)
        color(c_fachada_taupe)
        translate([-larg/2 - 1.2, -prof/2 - 1.2, 0])
        cube([larg + 2.4, prof + 2.4, pe_direito_terreo]);

        // Vitrine perimetral do embasamento
        color(c_vidro) {
            translate([-larg/2 - 1.26, -prof/2 + 1.5, 0.4])
            cube([0.10, prof - 3.0, pe_direito_terreo - 1.0]);
            translate([larg/2 + 1.16, -prof/2 + 1.5, 0.4])
            cube([0.10, prof - 3.0, pe_direito_terreo - 1.0]);
        }

        // Laje de transição
        color(c_portaria_cinza)
        translate([-larg/2 - 1.6, -prof/2 - 1.6, pe_direito_terreo])
        cube([larg + 3.2, prof + 3.2, 0.45]);

        // Pavimentos Tipo
        for (i = [0 : andares_render - 1]) {
            translate([0, 0, pe_direito_terreo + 0.45 + i * pe_direito_tipo])
            pavimento_tipo(
                larg, prof, pe_direito_tipo,
                (i % 2 == 0) ? c_fachada_clara : [0.85, 0.84, 0.81]
            );
        }

        // Cobertura Técnica / Ático / Caixa d'água (se não estiver em modo corte)
        if (!mostrar_corte_fachada) {
            z_topo = pe_direito_terreo + 0.45 + andares_render * pe_direito_tipo;
            color(c_portaria_cinza)
            translate([-larg/2 - 0.3, -prof/2 - 0.3, z_topo])
            cube([larg + 0.6, prof + 0.6, 1.4]);

            // Barrilete / Casa de máquinas
            color(c_cobertura_torre)
            translate([-larg/4, -prof/3, z_topo + 1.4])
            cube([larg/2, prof*0.66, 3.6]);

            // Friso bronze de coroamento
            color(c_bronze)
            translate([-larg/2 - 0.45, -prof/2 - 0.45, z_topo + 1.2])
            cube([larg + 0.9, prof + 0.9, 0.25]);
        }
    }
}

// ============================================================================
// 5. COMPLEXO DE PISCINAS (Itens 12, 13, 14, 15)
// ============================================================================
module complexo_piscinas() {
    // Base em deck de madeira elevada (ao sul da Torre Norte e leste da Torre Sul)
    color(c_deck_madeira)
    translate([-28, -34, 0.05]) cube([24, 30, 0.22]);

    // Item 14: Pacific Pool & Spa (Raia longa paralela à R. Visconde de Parnaíba)
    translate([-13.5, -31.5, 0.05]) {
        color(c_borda_piscina) cube([7.2, 24.5, 0.32]);
        color(c_agua_piscina)  translate([0.45, 0.45, 0.22]) cube([6.3, 23.6, 0.14]);
        // Prainha molhada com espreguiçadeiras (pág. 19)
        if (mostrar_detalhes_lazer) {
            for (y = [16.5, 19.0, 21.5]) {
                translate([1.4, y, 0.22]) rotate([0, 0, 90]) espreguicadeira();
            }
        }
        // Canteiros de palmeiras dentro da piscina (pág. 11 e 20)
        for (y = [5.0, 10.5]) {
            color(c_borda_piscina) translate([0.4, y, 0.20]) cube([1.8, 1.8, 0.25]);
            if (mostrar_vegetacao)
                translate([1.3, y + 0.9, 0.45]) arvore_palmeira(altura = 7.2, raio_copa = 2.4);
        }
    }

    // Item 12: Kids Pool (Piscina infantil anexa à norte do deck)
    translate([-26.5, -13.5, 0.05]) {
        color(c_borda_piscina) cube([10.5, 6.8, 0.30]);
        color(c_agua_piscina)  translate([0.4, 0.4, 0.20]) cube([9.7, 6.0, 0.14]);
    }

    // Item 13: Beach Lounge (Pérgolas / Gazebos e espreguiçadeiras entre Kids Pool e Piscina Adulto)
    translate([-26.5, -26.5, 0.27]) {
        for (x = [0, 4.2, 8.4]) {
            if (mostrar_detalhes_lazer) {
                translate([x, 0, 0]) espreguicadeira();
            }
        }
        translate([0.5, 4.2, 0]) pergola_cabana(larg = 3.2, prof = 3.0, alt = 2.6);
        translate([5.2, 4.2, 0]) pergola_cabana(larg = 3.2, prof = 3.0, alt = 2.6);
    }

    // Item 15: Pacific Garden (Área de estar gramada no canto sudeste)
    translate([-26, -42, 0.05]) {
        color(c_grama_escura) cube([18, 7.5, 0.12]);
        if (mostrar_detalhes_lazer) {
            translate([1.5, 2.0, 0.12]) pergola_cabana(larg = 3.0, prof = 3.0, alt = 2.5);
            for (x = [7.5, 10.5, 13.5]) {
                translate([x, 2.5, 0.12]) espreguicadeira();
            }
        }
    }
}

// ============================================================================
// 6. BEACH HOUSE (Item 20 - Pág. 24 e 25)
// ============================================================================
module beach_house() {
    translate([-58, -16, 0.05]) {
        // Deck amplo
        color(c_deck_madeira) cube([14, 15, 0.20]);
        // Pavilhão coberto (área gourmet + estar)
        color(c_fachada_clara) translate([0, 0, 0.20]) cube([14, 6.2, 3.6]);
        color(c_vidro) translate([1.2, 6.1, 0.25]) cube([11.6, 0.12, 2.9]);
        color(c_madeira_escura) translate([0.4, 0.4, 0.25]) cube([0.4, 5.4, 3.2]);
        // Piscina privativa da Beach House
        color(c_borda_piscina) translate([1.5, 7.8, 0.20]) cube([7.5, 4.8, 0.28]);
        color(c_agua_piscina)  translate([1.9, 8.2, 0.34]) cube([6.7, 4.0, 0.16]);
        // Espreguiçadeiras externas
        if (mostrar_detalhes_lazer) {
            for (x = [9.8, 11.4]) {
                translate([x, 8.2, 0.20]) espreguicadeira();
            }
        }
    }
}

// ============================================================================
// 7. COMPLEXO ESPORTIVO: TENNIS COURT, BEACH ARENA, BEACH GRILL (Itens 21, 22, 23)
// ============================================================================
module complexo_esportivo() {
    // Item 21: Tennis Court (Quadra de tênis saibro - pág. 26)
    translate([-76, 6, 0.05]) {
        color(c_quadra_saibro) cube([32, 16, 0.12]);
        // Linhas brancas
        color(c_linha_branca) {
            translate([4.0, 2.5, 0.13]) cube([24.0, 0.12, 0.02]);
            translate([4.0, 13.5, 0.13]) cube([24.0, 0.12, 0.02]);
            translate([4.0, 2.5, 0.13]) cube([0.12, 11.12, 0.02]);
            translate([28.0, 2.5, 0.13]) cube([0.12, 11.12, 0.02]);
            // Área de saque
            translate([9.6, 2.5, 0.13]) cube([0.10, 11.0, 0.02]);
            translate([22.4, 2.5, 0.13]) cube([0.10, 11.0, 0.02]);
            translate([9.6, 8.0, 0.13]) cube([12.8, 0.10, 0.02]);
        }
        // Rede central
        color(c_linha_branca) translate([15.95, 1.8, 0.12]) cube([0.08, 12.4, 0.95]);
        color(c_portaria_cinza) {
            translate([15.9, 1.75, 0.12]) cylinder(h = 1.1, r = 0.07);
            translate([15.9, 14.25, 0.12]) cylinder(h = 1.1, r = 0.07);
        }
        // Alambrado perimetral
        color(c_tela_alambrado) {
            translate([0, 0, 0.12]) cube([32, 0.08, 3.2]);
            translate([0, 15.92, 0.12]) cube([32, 0.08, 3.2]);
            translate([0, 0, 0.12]) cube([0.08, 16, 4.0]);
            translate([31.92, 0, 0.12]) cube([0.08, 16, 4.0]);
        }
    }

    // Item 22: Beach Arena (Quadra de areia - pág. 27)
    translate([-64, 24.5, 0.05]) {
        color(c_borda_piscina) cube([18, 11, 0.16]);
        color(c_areia) translate([0.4, 0.4, 0.08]) cube([17.2, 10.2, 0.14]);
        // Rede de beach tennis / vôlei
        color(c_linha_branca) translate([8.95, 1.2, 0.22]) cube([0.08, 8.6, 1.7]);
        color(c_portaria_cinza) {
            translate([8.9, 1.1, 0.22]) cylinder(h = 2.1, r = 0.06);
            translate([8.9, 9.9, 0.22]) cylinder(h = 2.1, r = 0.06);
        }
        // Puffs verdes laterais (pág. 27)
        if (mostrar_detalhes_lazer) {
            color(c_puff_verde) {
                translate([1.8, 0.6, 0.22]) cube([1.4, 1.0, 0.45]);
                translate([3.6, 0.6, 0.22]) cube([1.4, 1.0, 0.45]);
            }
        }
    }

    // Item 23: Beach Grill (Pavilhão de churrasqueira - pág. 28)
    translate([-42, 8, 0.05]) {
        color(c_deck_madeira) cube([7.5, 14.5, 0.18]);
        color(c_fachada_clara) translate([0, 0, 3.3]) cube([7.8, 14.8, 0.42]);
        color(c_portaria_cinza) {
            for (x = [0.2, 7.1], y = [0.2, 7.2, 14.1]) {
                translate([x, y, 0.18]) cube([0.35, 0.35, 3.12]);
            }
        }
        // Bancada gourmet / churrasqueira
        color(c_madeira_escura) translate([0.6, 2.0, 0.18]) cube([1.1, 10.5, 0.92]);
        color(c_portaria_cinza) translate([0.6, 5.5, 1.10]) cube([1.0, 2.2, 2.20]);
    }
}

// ============================================================================
// 8. KIDS ARENA (Item 9 - Playground de madeira - pág. 16)
// ============================================================================
module kids_arena() {
    translate([-42, 27, 0.05]) {
        color(c_calcada) cube([11, 8, 0.14]);
        // Duas torres de madeira interligadas por ponte
        for (x = [1.5, 6.2]) {
            translate([x, 2.2, 0.14]) {
                color(c_deck_madeira) {
                    cube([0.15, 0.15, 3.2]);
                    translate([2.0, 0, 0]) cube([0.15, 0.15, 3.2]);
                    translate([0, 2.0, 0]) cube([0.15, 0.15, 3.2]);
                    translate([2.0, 2.0, 0]) cube([0.15, 0.15, 3.2]);
                    // Plataforma
                    translate([0, 0, 1.5]) cube([2.15, 2.15, 0.12]);
                }
                // Telhado duas águas
                color(c_madeira_escura)
                translate([-0.15, -0.15, 3.1])
                rotate([0, 0, 0])
                cube([2.45, 2.45, 0.45]);
            }
        }
        // Ponte suspensa entre torres
        color(c_areia) translate([3.65, 2.8, 1.55]) cube([2.55, 0.95, 0.10]);
        // Rampa de escalada
        color(c_deck_madeira)
        translate([1.8, 0.6, 0.14])
        rotate([38, 0, 0])
        cube([1.6, 0.12, 2.2]);
        // Escorregador verde
        color(c_copa_verde)
        translate([8.4, 2.8, 0.14])
        rotate([0, -35, 0])
        cube([0.75, 0.9, 2.4]);
    }
}

// ============================================================================
// 9. PET PARK (Item 24 - ao longo da Rua Passos)
// ============================================================================
module pet_park() {
    translate([-82, -23, 0.05])
    rotate([0, 0, -21]) {
        color(c_grama_escura) cube([24, 9.5, 0.08]);
        color(c_tela_alambrado) {
            cube([24, 0.08, 1.3]);
            translate([0, 9.42, 0]) cube([24, 0.08, 1.3]);
            cube([0.08, 9.5, 1.3]);
            translate([23.92, 0, 0]) cube([0.08, 9.5, 1.3]);
        }
        // Túnel e obstáculo de agilidade
        color(c_bronze) {
            translate([6, 4.5, 0.55]) rotate([0, 90, 0]) cylinder(h = 2.6, r = 0.45);
            translate([13, 3.0, 0.08]) cube([0.15, 2.2, 0.85]);
        }
    }
}

// ============================================================================
// 10. PAISAGISMO E VEGETAÇÃO PERIMETRAL
// ============================================================================
module vegetacao_paisagismo() {
    // Palmeiras ao longo da Rua Visconde de Parnaíba e piscinas
    for (y = [-36, -24, -12, 0, 12, 28, 38]) {
        translate([-2.5, y, 0.05]) arvore_palmeira(altura = 8.5 + (y % 3) * 0.6, raio_copa = 2.5);
    }
    // Árvores floridas rosa próximas à Beach House / Beach Arena / Beach Grill (pág. 24, 27, 28)
    for (p = [[-45, 2], [-56, 2], [-66, 22], [-44, 22], [-62, -2], [-72, -16]]) {
        translate([p[0], p[1], 0.05]) arvore_florida(altura = 5.2, raio_copa = 2.1);
    }
    // Cercas vivas nos limites do terreno
    translate([-3.5, -20, 0.05]) rotate([0, 0, 90]) cerca_viva(56, 1.0, 2.0);
    translate([-60, 39, 0.05]) cerca_viva(38, 1.0, 2.2);
}

// ============================================================================
// MONTAGEM FINAL DO EMPREENDIMENTO
// ============================================================================
module living_pacific_belem() {
    if (mostrar_entorno_ruas) entorno_ruas();
    terreno_base();
    portaria_principal();

    if (mostrar_pavimento_lazer) {
        complexo_piscinas();
        beach_house();
        complexo_esportivo();
        kids_arena();
        pet_park();
    }

    if (mostrar_torres) {
        // Torre Norte (Lobby, Coworking, Mini Market, Kids Space, Yacht Pub, Lounge Festas)
        torre_residencial(
            larg = 18, prof = 26,
            num_andares = andares_torre_norte,
            pos_x = -21, pos_y = 18, rot_z = 0
        );
        // Torre Sul (Fitness, Massage & Spa, Games, Yoga Deck)
        torre_residencial(
            larg = 24, prof = 16,
            num_andares = andares_torre_sul,
            pos_x = -38, pos_y = -28, rot_z = 0
        );
    }

    if (mostrar_vegetacao) {
        vegetacao_paisagismo();
    }
}

// Chamada principal
living_pacific_belem();
