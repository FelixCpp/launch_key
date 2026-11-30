import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../domain/repositories/app_icon_repository.dart';
import 'app_icon_image.dart';

class const AppIcon({
  super.key,
  required final String path,
  final double size = 32,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final repository = RepositoryProvider.of<AppIconRepository>(context);
    final sizePx = (size * MediaQuery.devicePixelRatioOf(context)).round();

    return Image(
      image: AppIconImage(
        path: path,
        sizePx: sizePx,
        loader: repository.fetchAppIcon,
      ),
      width: size,
      height: size,
      gaplessPlayback: true,
      errorBuilder: (_, _, _) {
        return Icon(Icons.apps, size: size);
      },
    );
  }
}
