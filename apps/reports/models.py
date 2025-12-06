from django.db import models
from django.conf import settings
from apps.crops.models import Crop

class ImageReport(models.Model):
    user = models.ForeignKey(settings.AUTH_USER_MODEL, on_delete=models.CASCADE)
    farm_name = models.CharField(max_length=200, blank=True, null=True)
    crop = models.ForeignKey(Crop, on_delete=models.SET_NULL, null=True)
    image = models.ImageField(upload_to='reports/%Y/%m/%d/')
    predicted_label = models.CharField(max_length=200, blank=True, null=True)
    confidence = models.FloatField(blank=True, null=True)
    confirmed_label = models.CharField(max_length=200, blank=True, null=True)
    created_at = models.DateTimeField(auto_now_add=True)

    def __str__(self):
        return f"Report {self.id} by {self.user.username}"
