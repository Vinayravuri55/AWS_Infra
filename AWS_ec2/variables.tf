variable "instance_type" {
    type =  string
    default = "t2.micro"
}

variable "pem_key" {
    type =  string
    default = "july-2025"
}

variable "ami_id" {
    type = string
    default = "ami-02b8269d5e85954ef"
}

variable "pem_file_name" {
    type = string
    default = "terra_pem.pem"
}