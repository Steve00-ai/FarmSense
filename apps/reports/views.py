from rest_framework import viewsets, permissions
from rest_framework.permissions import AllowAny
from .models import ImageReport
from .serializers import ImageReportSerializer

class ImageReportViewSet(viewsets.ModelViewSet):
    queryset = ImageReport.objects.all().order_by('-created_at')
    serializer_class = ImageReportSerializer
    permission_classes = [AllowAny]  # Allow access for frontend, can restrict later

    def get_serializer_context(self):
        context = super().get_serializer_context()
        context['request'] = self.request
        return context

    def perform_create(self, serializer):
        # If user is authenticated, use that user, otherwise use first user as default
        if self.request.user.is_authenticated:
            report = serializer.save(user=self.request.user)
        else:
            # For demo purposes, use first user if available
            from django.contrib.auth import get_user_model
            User = get_user_model()
            default_user = User.objects.first()
            if default_user:
                report = serializer.save(user=default_user)
            else:
                report = serializer.save()
        # enqueue a Celery task to run server-side inference
        return report
