<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Landpage.aspx.cs" Inherits="APRR.Views.Landpage" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head>
    <meta charset="utf-8" />
    <title>landpage</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
        rel="stylesheet" integrity="sha384-T3c6CoIi6uLrA9TneNEoa7RxnatzjcDSCmG1MXxSR1GAsXEV/Dwwykc2MPK8M2HN" crossorigin="anonymous">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css"
        integrity="sha512-DTOQO9RWCH3ppGqcWaEA1BIZOC6xxalwEsw9c2QQeAIftl+Vegovlnee1c9QX4TctnWMn13TZye+giMm8e2LwA==" crossorigin="anonymous" referrerpolicy="no-referrer" />
    <link rel="https://fonts.googleapis.com/css?family=Montserrat:400,400i,700" />
    <style>
         
        .navbar form input {
            width: 400px;
            padding: 11px;
            border-radius: 35px;
            border-radius: 35px;
            background:#ebebeb;
        }

        .navbar-nav .nav-item {
            text-align: center;
        }

            .navbar-nav .nav-item a {
                padding: 0px 26px;
            }

        .fa-solid,
        .fa-brands,
         .fas {
            font-weight: 900;
            font-size: 20px;
            color: #8d8d8d;
            color: #404040;
             color:#2d9d2d;

        }

        .bg-body-tertiary {
            --bs-bg-opacity: 1;
            background: #fff !important;
        }

        body {
            background-color: #f1f1f1;
             background:#ebebeb;
        }

        .navbar-nav .nav-item .nav-link {
            color: #a9a7a7;
            color:#2d9d2d;
            font-weight:500;
            padding-top:5px;
        }

        .profile .card {
            /*height: 300px;*/
            border-radius: 15px;
        }
    </style>
    <style>
        .card .banner {
            background-image: url("../Images/11.jpg");
            background-position: center;
            background-repeat: no-repeat;
            background-size: cover;
            min-height: 11rem;
            /*display: flex;*/
            align-items: flex-end;
            justify-content: center;
            box-sizing: border-box;
            border-radius:15px 15px 0px 0px;
        }

            .card .banner img {
                background-color: #fff;
                width: 8rem;
                height: 8rem;
                box-shadow: 0 0.5rem 1rem rgba(0,0,0,0.3);
                border-radius: 50%;
                transform: translateY(75%);
                transition: transform 200ms cubic-bezier(0.18, 0.89, 0.32, 1.28);
                margin-left:50px;
            }

                .card .banner img:hover {
                    transform: translateY(68%) scale(1.1);
                }

        .card .menu {
            width: 100%;
            /*height: 5.5rem;*/
            padding: 1rem;
            display: flex;
            align-items: flex-start;
            justify-content: flex-end;
            position: relative;
            box-sizing: border-box;
        }
        .card .menu .opener {
  width: 2.5rem;
  height: 2.5rem;
  position: relative;
  border-radius: 50%;
  transition: background-color 100ms ease-in-out;
}
.card .menu .opener:hover {
  background-color: #f2f2f2;
}
.card .menu .opener span {
  background-color: #404040;
  width: 0.3rem;
  height: 0.3rem;
  position: absolute;
  top: 0;
  left: calc(50% - 0.2rem);
  border-radius: 50%;
}
.card .menu .opener span:nth-child(1) {
  top: 0.45rem;
}
.card .menu .opener span:nth-child(2) {
  top: 1.05rem;
}
.card .menu .opener span:nth-child(3) {
  top: 1.65rem;
}
.card h2.name {
   
  padding: 0 2rem 0.5rem;
  margin: 0;
}
.card .title {
  color: #a0a0a0;
  font-size: 0.85rem;
  
  padding: 0 2rem 1.2rem;
}
/*.card .actions {
  padding: 0 2rem 1.2rem;
  display: flex;
  flex-direction: column;
  order: 99;
}*/
 
 .card .menu .follow-btn{
     display:flex;
 }
.card .menu .follow-btn button {
  color: inherit;
  font: inherit;
  font-weight: bold;
  background-color: green;
  width: 100%;
  border: none;
  padding: 8px 31px;margin-left:16px;
  outline: none;
  color:#fff;
  box-sizing: border-box;
  border-radius: 1.5rem/50%;
  transition: background-color 100ms ease-in-out, transform 200ms cubic-bezier(0.18, 0.89, 0.32, 1.28);
}
.card .menu .follow{
    background-color:transparent !important;
    border:1px solid green !important;
    color:#000 !important;
}
.card .menu .follow-btn button:hover {
  background-color: #efb10a;
  transform: scale(1.1);
}
.card .menu .follow-btn button:active {
  background-color: #e8a200;
  transform: scale(1);
}
.introhead_info ul {
     padding-left:10px;
}


 .introhead_info ul li{
     list-style:none;
     padding:9px 0px;
     display:flex;
     align-items:center;
     font-size:15px;
     font-weight:600;
 }
 .introhead_info ul li p{
     padding-left:23px;
     margin-bottom:0px;
     color:#7a7a7a;
 }
  .introhead_info ul li p span{
      color:black;
  }
 .introhead h3{
     font-size:17px;
     font-weight:600;
     padding-bottom:11px;
     border-bottom:1px solid #d9d9d9;

 }
 .introhead_info .sociallink{
     color:#1692ff;
 }
 .nav-item.dropdown img{
     width:30px;
     border-radius:30px;
 }
 .nav-link.dropdown-toggle{
     padding-top:0px !important;
 }
 .about p{
     font-size:14px;
     color:#a0a0a0;
 }
 .card.info{
     height:200px ;
     background:#ebebeb;
 }
    </style>
</head>
<body>

    <nav class="navbar navbar-expand-lg bg-body-tertiary">
        <div class="container">
            <img src="assets/img/iconlogo1.png" height="45px" />
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarScroll" aria-controls="navbarScroll" aria-expanded="false" aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"></span>
            </button>
            <form class="d-flex" role="search">
                <input class="form-control me-2 mx-4" type="search" placeholder="Search" aria-label="Search">
            </form>
            <div class="collapse navbar-collapse" id="navbarScroll">
                <ul class="navbar-nav ms-auto my-2  my-lg-0 navbar-nav-scroll" style="--bs-scroll-height: 100px;">
                    <li class="nav-item">
                        <i class="fa-solid fa-house"></i>
                        <a class="nav-link active" aria-current="page" href="#">Home</a>
                    </li>
                    <li class="nav-item">
                        <i class="fa-solid fa-address-book"></i>
                        <a class="nav-link" href="#">Members</a>
                    </li>
                    <li class="nav-item">
                        <i class="fa-solid fa-lightbulb"></i>
                        <a class="nav-link disabled" aria-disabled="true">Guides</a>
                    </li>
                    <li class="nav-item">
                        <i class="fa-solid fa-bullhorn"></i>
                        <a class="nav-link disabled" aria-disabled="true">Martech</a>
                    </li>
                    <li class="nav-item">
                        <i class="fa-solid fa-building"></i>
                        <a class="nav-link disabled" aria-disabled="true">Agencies</a>
                    </li>
                    <li class="nav-item">
                        <i class="fa-solid fa-user-group"></i>
                        <a class="nav-link disabled" aria-disabled="true">Consultants</a>
                    </li>
                    <li class="nav-item dropdown">
                         <img src="../Images/person_1.jpg"  class="img-fluid" alt="" />
                        <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false">Janifer
                        </a>
                        <ul class="dropdown-menu">
                            <li><a class="dropdown-item" href="#">Action</a></li>
                            <li><a class="dropdown-item" href="#">Another action</a></li>
                            <li>
                                <hr class="dropdown-divider">
                            </li>
                            <li><a class="dropdown-item" href="#">Something else here</a></li>
                        </ul>
                    </li>
                </ul>

            </div>
        </div>
    </nav>
    
    <section class="profile my-3">
        <div class="container">
            <div class="row">
                <div class="col-md-8">
                    <div class="card">
                        <div class="banner">
                            <img src="../Images/person_1.jpg"  class="img-fluid" alt="" />
                        </div>
                        <div class="menu">
                               <div class="follow-btn">
                                <button> Message</button>
                                <button class="follow"> +Follow</button>
                            </div>
                            <div class="opener"><span></span><span></span><span></span></div>
                        </div>
                        <h2 class="name">Morgan Sweeney</h2>
                        <div class="title">Ant Collector</div>
                        <div class="actions"> 
                           
                        </div>
                    </div>
                    </div>
                    <div class="col-md-4">
                        <div class="card">
                            <div class="card-body">
                                <div class="introhead">
                                <h3>Intro</h3>
                                    </div>
                                 <div class="introhead_info"> 
                                <ul>
                                    <li>
                                        <i class="fa-solid fa-briefcase"></i>
                                        <p>CMO at SingleFire</p>
                                    </li>
                                      <li>
                                           <i class="fa-solid fa-graduation-cap"></i>
                                           <p>Went to <span>Oxford International</span></p>
                                      </li>
                                      <li>
                                           <i class="fa-solid fa-location-dot"></i>
                                            <p>Lives in <span>Virginia, NY </span></p>
                                      </li>
                                      <li>
                                           <i class="fa-solid fa-user-group"></i>
                                           <p>Follow by <span>12.5k people</span></p>
                                      </li>
                                      <li>
                                           <i class="fa-solid fa-envelope"></i>
                                           <p>Email <span class="sociallink">John@contact.com </span></p>
                                      </li>
                                      <li>
                                           <i class="fa-brands fa-linkedin"></i>
                                           <p>Linkedin <span class="sociallink">@jhon_s</span></p>
                                      </li>

                                </ul>
                                     </div>
                            </div>
                        </div>
                    </div>
                </div>
            <div class="about">
            <div class="row my-3">
                <div class="col-md-12">
                         <div class="card">
                             <div class="card-body">
                             <div class="introhead  ">
                                <h3>About</h3>
                                 <p>Morgan has collected ants since they were six years old and now has many dozen ants but none in their pants.Morgan has collected ants since they were six years old and now has many dozen ants but none in their pants.
                                     Morgan has collected ants since they were six years old and now has many dozen ants but none in their pants.Morgan has collected ants since they were six years old and now has many dozen ants but none in their pants.
                                     Morgan has collected ants since they were six years old and now has many dozen ants but none in their pants.Morgan has collected ants since they were six years old and now has many dozen ants but none in their pants.
                                 </p>
                                    </div>
                       </div>
                             <div class="row p-3">
                              <div class="col-md-6">
                    <div class="card info"></div>
                </div>
                <div class="col-md-6">
                     <div class="card info"></div>
                </div>
                                 </div>
                             </div>
                </div>
               
            </div>
            </div>
            </div>
    </section>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-C6RzsynM9kWDrMNeT87bh95OGNyZPhcTNXj1NW7RuBCsyN/o0jlpcV8Qyq46cDfL" crossorigin="anonymous"></script>
</body>
</html>
