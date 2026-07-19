# AWS Custom VPC EC2 Web Server Architecture

## Project Overview

This project demonstrates the manual deployment of a public-facing Apache web server inside a custom Amazon Web Services (AWS) Virtual Private Cloud (VPC).

The architecture was designed to understand how networking, security, compute, and application layers work together.

---

# AWS Region

Region:
us-east-1
Location:


US East (N. Virginia)


---

# Network Architecture

## Virtual Private Cloud (VPC)

Name:


valarie-vpc


CIDR Block:


10.0.0.0/16


Purpose:

The VPC provides an isolated virtual network environment inside AWS.

The /16 CIDR provides enough address space for future expansion.

---

# Public Subnet

Name:


public-subnet-1


CIDR:


10.0.1.0/24


Availability Zone:


us-east-1a


Purpose:

The public subnet hosts internet-facing resources such as the EC2 web server.

---

# Internet Gateway

Name:


valarie-IGW


Purpose:

Provides communication between the VPC and the public internet.

Traffic path:


EC2
|
Route Table
|
Internet Gateway
|
Internet


---

# Route Table

Name:


valarie-public-RT


Routes:

| Destination | Target |
|---|---|
| 10.0.0.0/16 | local |
| 0.0.0.0/0 | Internet Gateway |

Explanation:

The local route allows communication inside the VPC.

The default route allows internet-bound traffic through the Internet Gateway.

---

# Compute Layer

## EC2 Web Server

Operating System:


Amazon Linux 2023


Instance Type:


t2.micro


Private IP:


10.0.1.163


Public IP:


3.238.141.156


Application:


Apache HTTP Server


---

# Security Design

## Security Group

Name:


valarie-web-SG


Inbound Rules:

| Protocol | Port | Source | Purpose |
|---|---|---|---|
| SSH | 22 | Administrator IP | Server management |
| HTTP | 80 | 0.0.0.0/0 | Website access |

Outbound Rules:


All Traffic
0.0.0.0/0


Purpose:

Allows the EC2 instance to communicate with required external services.

---

# Application Verification

Apache was tested locally:

Command:


curl localhost


Result:


It works! Apache httpd


Public access was verified through:


http://EC2-public-IP


---

# Troubleshooting Lessons

## Issue 1: EC2 Could Not Access Internet

Symptom:


curl https://aws.amazon.com


failed.

Root cause:

Outbound Security Group only allowed HTTP port 80.

HTTPS requires port:


443


Resolution:

Changed outbound rules to:


All Traffic → 0.0.0.0/0


---

## Issue 2: Website Was Not Publicly Accessible

Symptom:


curl localhost


worked, but browser access failed.

Root cause:

Inbound HTTP traffic was blocked.

Resolution:

Added:


HTTP TCP 80
0.0.0.0/0


---

# Lessons Learned

A cloud application depends on multiple layers working together:

1. Networking
2. Routing
3. Security
4. Compute
5. Operating System
6. Application

Troubleshooting requires following the traffic flow and identifying the layer causing failure.
