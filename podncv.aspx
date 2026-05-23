<%@ Page Title="Pod n CV" Language="C#" MasterPageFile="~/DrugEra.Master" AutoEventWireup="true" CodeBehind="podncv.aspx.cs" Inherits="DrugEraPharma.podncv" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <!-- Bootstrap 5 CSS (Use CDN for better reliability) -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <style>
        /* Ensure images are the same size */
        .carousel-item img {
            height: 800px; /* Adjust height as needed */
            object-fit: cover;
        }
          .carousel-control-prev-icon,
        .carousel-control-next-icon {
            filter: invert(24%) sepia(98%) saturate(747%) hue-rotate(202deg) brightness(91%) contrast(92%);
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container py-5">
        <h2 class="text-center mb-4">Pod n CV Product </h2>

        <!-- Bootstrap Carousel -->
        <div id="productCarousel" class="carousel slide" data-bs-ride="carousel">
            <div class="carousel-inner">
                <div class="carousel-item active">
                    <img src="images/pod1.jpg" class="d-block w-100" alt="Pod Image 1">
                </div>
                <div class="carousel-item">
                    <img src="images/pod2.jpg" class="d-block w-100" alt="Pod Image 2">
                </div>
                <div class="carousel-item">
                    <img src="images/pod.jpg" class="d-block w-100" alt="Pod Image 3">
                </div>
            </div>

            <!-- Carousel Controls (Previous & Next Buttons) -->
            <button class="carousel-control-prev" type="button" data-bs-target="#productCarousel" data-bs-slide="prev">
                <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                <span class="visually-hidden">Previous</span>
            </button>
            <button class="carousel-control-next" type="button" data-bs-target="#productCarousel" data-bs-slide="next">
                <span class="carousel-control-next-icon" aria-hidden="true"></span>
                <span class="visually-hidden">Next</span>
            </button>
        </div>
    </div>

    <!-- Bootstrap 5 JS (Use CDN for better reliability) -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</asp:Content>
