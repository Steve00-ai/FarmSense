from rest_framework import viewsets
from rest_framework.permissions import AllowAny
from .models import Crop, Disease
from .serializers import CropSerializer, DiseaseSerializer

class CropViewSet(viewsets.ModelViewSet):
    queryset = Crop.objects.all()
    serializer_class = CropSerializer
    permission_classes = [AllowAny]  # Allow read access for now

class DiseaseViewSet(viewsets.ModelViewSet):
    queryset = Disease.objects.all()
    serializer_class = DiseaseSerializer
    permission_classes = [AllowAny]  # Allow read access for now

