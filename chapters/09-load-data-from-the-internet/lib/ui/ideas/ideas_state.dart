import '../../models/idea.dart';

sealed class IdeasState {
  const IdeasState();
}

class IdeasLoading extends IdeasState {
  const IdeasLoading();
}

class IdeasFailed extends IdeasState {
  const IdeasFailed(this.message);

  final String message;
}

class IdeasLoaded extends IdeasState {
  const IdeasLoaded(this.ideas);

  final List<Idea> ideas;
}
