import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:ptsmobile/src/core/theme/app_size.dart';
import 'package:ptsmobile/src/features/profile/models/destination_model.dart';
import 'package:ptsmobile/src/shared/components/string_extionsions.dart';
import 'package:ptsmobile/src/shared/extensions/context_extensions.dart';
import 'package:ptsmobile/src/shared/utils.dart';



class DestinationItem extends StatelessWidget {
  final Destination destination;
  final VoidCallback? onTap;

  const DestinationItem({
    Key? key,
    required this.destination,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return 
    Container(
      width: 218,
      // height: 216,
      margin: EdgeInsets.only(bottom: 30),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
      color: context.colorScheme.tertiaryContainer, // Couleur de fond
      border: Border.all(
        color: context.colorScheme.outline, // Couleur de la bordure
        width: 1, // Épaisseur de la bordure
      ),
      borderRadius: BorderRadius.circular(10), // Coins arrondis
    ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
                 ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                destination.imageUrl,
                fit: BoxFit.cover,
                width: 330,
                height: 150,
              ),
              ),
                   Positioned(
                    top: 5,
                    right: 8,
                   child: 
                  Container(
                     margin: EdgeInsets.only(top: 11, right: 11),
                    // width: 28,
                    height: 40,
                    padding: EdgeInsets.all(0),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: IconButton(
                      icon: Icon(
                        size: 24,
                        IconsaxPlusBroken.heart,
                        color: context.colorScheme.primary,
                      ),
                      onPressed: () {},
                    ),
                  ),
              )
            ],
          ),
          
          gapH8,
          
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [ 
          Row(
            children: [
              Icon(
                IconsaxPlusBroken.location,
                size: 16,
                color: context.colorScheme.tertiary,
              ),
              Text(
                destination.name.capitalize().truncateWithEllipsis(25),
                style: context.textTheme.titleMedium!.copyWith(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  color: context.colorScheme.tertiary,
                ),
              ),

            ],
          ),
          
                  // Container(
                  //   margin: EdgeInsets.only(top: 11, left: 11),
                  //   padding: EdgeInsets.all(6),
                  //   // width: 62,
                  //   // height: 28,
                  //   decoration: BoxDecoration(
                  //     color: context.colorScheme.tertiaryContainer,
                  //     borderRadius: BorderRadius.circular(7),
                  //   ),
                  //   child:
                  //   )
                     Row(
                      children: [
                        Icon(
                        Icons.star,
                        size: 16,
                        color: Colors.amberAccent,
                      ),
                      gapW10,
                      Text(
                      destination.rating.toString(),
                      style: context.textTheme.bodySmall!.copyWith(
                        fontSize: 14,
                        color: context.colorScheme.outline,
                      ),
                    ),

                      ],
                  ),
          Row(
            children: [
              Icon(
                IconsaxPlusBroken.location,
                size: 12,
                color: context.colorScheme.tertiary,
              ),
              Text(
                ' à ${destination.distance}  Km d’ici',
                style: context.textTheme.titleMedium!.copyWith(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  color: context.colorScheme.tertiary,
                ),
              ),

            ],
          ),
          

          
            ],
          ),

          gapH8,
          // Row(
          //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //   children: [ 
          //     Text(
          //       destination.price.toString(),
          //       style: context.textTheme.bodySmall!.copyWith(
          //         fontSize: 14,
          //         color: context.colorScheme.secondaryContainer,
          //       ),
          //     ),
          //     gapW10,
             
          //   ],
          // ),
              Text(
                '${formatPrice(destination.price)} XAF',
                style: context.textTheme.titleLarge!.copyWith(
                  fontSize: 18,
                  color: context.colorScheme.primary,
                ),
              ),
        ],
      ),
    );
    // Container(
    //   width: double.infinity,
    //   decoration: BoxDecoration(
    //     color: Colors.white,
    //     border: Border.all(
    //       color: context.colorScheme.outline,
    //       width: 1,
    //     ),
    //     borderRadius: BorderRadius.circular(10),
    //   ),
    //   padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    //   margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    //   child: Stack(
    //     children: [
    //       // Bookmark icon
    //       Positioned(
    //         right: 1,
    //         top: 1,
    //         child: IconButton(
    //           icon: Icon(
    //             Icons.bookmark,
    //             size: 24,
    //             color: context.colorScheme.primary,
    //           ),
    //           onPressed: () {},
    //         ),
    //       ),
    //       Row(
    //         children: [
    //           // Image principale
    //           ClipRRect(
    //             borderRadius: BorderRadius.circular(10),
    //             child: Image.network(
    //               destination.imageUrl,
    //               fit: BoxFit.cover,
    //               width: 108,
    //               height: 108,
    //             ),
    //           ),
    //           gapW12,
    //           Expanded(
    //             child: Column(
    //               crossAxisAlignment: CrossAxisAlignment.start,
    //               children: [
    //                 // Nom de la destination
    //                 Text(
    //                   destination.name,
    //                   style: context.textTheme.titleMedium!.copyWith(
    //                     color: context.colorScheme.tertiary,
    //                   ),
    //                 ),
    //                 gapH4,
    //                 // Localisation
    //                 Row(
    //                   children: [
    //                     Icon(
    //                       Icons.location_on,
    //                       size: 14,
    //                       color: context.colorScheme.tertiary,
    //                     ),
    //                     gapW4,
    //                     Expanded(
    //                       child: Text(
    //                         destination.location,
    //                         style: context.textTheme.bodySmall!.copyWith(
    //                           fontSize: 12,
    //                           color: context.colorScheme.outlineVariant,
    //                         ),
    //                         overflow: TextOverflow.ellipsis,
    //                       ),
    //                     ),
    //                   ],
    //                 ),
    //                 gapH8,
    //                 // Rating et prix
    //                 Row(
    //                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //                   children: [
    //                     Row(
    //                       children: [
    //                         Icon(
    //                           Icons.star,
    //                           size: 14,
    //                           color: Colors.amber,
    //                         ),
    //                         gapW4,
    //                         Text(
    //                           destination.rating.toStringAsFixed(1),
    //                           style: context.textTheme.bodySmall!.copyWith(
    //                             fontSize: 12,
    //                             color: context.colorScheme.tertiary,
    //                           ),
    //                         ),
    //                       ],
    //                     ),
    //                     Text(
    //                       '\$${destination.price.toStringAsFixed(0)}',
    //                       style: context.textTheme.bodySmall!.copyWith(
    //                         fontSize: 14,
    //                         fontWeight: FontWeight.bold,
    //                         color: context.colorScheme.primary,
    //                       ),
    //                     ),
    //                   ],
    //                 ),
    //                 gapH12,
    //                 // Bouton action
    //                 SizedBox(
    //                   width: 90,
    //                   height: 28,
    //                   child: ElevatedButton(
    //                     onPressed: onTap,
    //                     style: ElevatedButton.styleFrom(
    //                       padding: EdgeInsets.zero,
    //                       backgroundColor: context.colorScheme.onPrimaryContainer,
    //                     ),
    //                     child: Text(
    //                       'Réserver',
    //                       style: context.textTheme.bodySmall!.copyWith(
    //                         fontSize: 12,
    //                         color: context.colorScheme.primary,
    //                       ),
    //                     ),
    //                   ),
    //                 ),
    //               ],
    //             ),
    //           ),
    //         ],
    //       ),
    //     ],
    //   ),
    // );
  }
}



// import 'package:flutter/material.dart';
// import 'package:ptsmobile/src/core/theme/app_size.dart';
// import 'package:ptsmobile/src/shared/extensions/context_extensions.dart';

// class CoursItem extends StatelessWidget {
  
//   final String contentImage;
//   final String title;
//   final String? profilImage;
//   final String name;
//   final String btnText;
//   final String? prise;
//   final VoidCallback? btnTap;

//   const CoursItem({
//     Key? key,
//     required this.title,
//     this.profilImage,
//     this.prise,
//     required this.contentImage,
//     required this.name,
//     required this.btnText,
//     this.btnTap,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       decoration: BoxDecoration(
//       color: Colors.white, // Couleur de fond (modifiable ou transparent)
//       border: Border.all(
//           color: Theme.of(context).colorScheme.outline, // Couleur de la bordure
//         width: 1, // Épaisseur de la bordure
//       ),
//       borderRadius: BorderRadius.all(
//         Radius.circular(10), // Rayon des coins arrondis
//       ),
//     ),
//       padding: EdgeInsets.symmetric(horizontal: 12,vertical: 8),
//       margin: EdgeInsets.symmetric(horizontal: 12,vertical: 8),
//       child: Stack(
//         children: [
//           Positioned(
//             right: 1,
//             top: 1,
//             child: IconButton(
//                       icon: Icon(
//                         size: 24,
//                         Icons.bookmark,
//                         color: context.colorScheme.primary,
//                       ),
//                       onPressed: () {},
//                 )
//           ),
//           Row(
//         children: [
//            ClipRRect(
//               borderRadius: BorderRadius.circular(10),
//               child: Image.asset(
//                 contentImage,
//                 fit: BoxFit.cover,
//                 width: 108,
//                 height: 108,
//               ),
//               ),
//           gapW12,
//          Expanded(
//           child:  Column(
//             mainAxisAlignment: MainAxisAlignment.start,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
              
//               Text(
//                 title,
//                 style: context.textTheme.titleMedium!.copyWith(
//                   // fontSize: 14,
//                   color: context.colorScheme.outline,
//                 ),
//               ),
//             gapH8,
//              Row(
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 profilImage != null
//                   ? CircleAvatar(
//                       radius: 10,
//                       backgroundColor: Theme.of(context).colorScheme.surface,
//                       backgroundImage: AssetImage(profilImage!),
//                     )
//                   :  CircleAvatar(
//                          radius: 10,
//                           backgroundColor: Theme.of(context).colorScheme.surface,
//                           child: Icon(
//                             Icons.person,
//                             size: 15,
//                             color: Theme.of(context).colorScheme.tertiary,
//                           ),
//                     )
//                       ,
//                       gapW6,
//                 Text(
//               name,
//               style: context.textTheme.bodySmall!.copyWith(
//                 fontSize: 12,
//                 color: context.colorScheme.outlineVariant,
//               ),
//             ),
                
//               ],
//             ),
//             gapH12,
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//                  gapW10,
             
//             ],
//           ),
//           Row(
//             children: [
//               Text(
//                 prise ??'',
//                 style: context.textTheme.bodySmall!.copyWith(
//                   fontSize: 14,
//                   color: context.colorScheme.primaryContainer,
//                 ),
//               ),
//               gapW10,
//                SizedBox(
//               width: 49,
//               height: 20,
//               child:  ElevatedButton(
//                 onPressed: btnTap, 
//                 style: ElevatedButton.styleFrom(
//                   padding: EdgeInsets.all(0),
//                   backgroundColor: context.colorScheme.onPrimaryContainer,
//                 ),
//                 child:   Text(
//                 btnText,
//                 style: context.textTheme.bodySmall!.copyWith(
//                   fontSize: 10,
//                   color: context.colorScheme.secondary,
//                 ),
//                 )
//               ),
//              ),

//             ],
//           )
         
//             ],
//           ),
//          )
          
         
//         ],
//       ),
//         ],
//       )
//     );
//   }
// }
