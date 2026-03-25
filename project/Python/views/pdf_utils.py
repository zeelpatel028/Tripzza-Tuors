from fpdf import FPDF
import io
import re
from datetime import datetime

def clean_text(text):
    """Remove non-Latin-1 characters (like emojis) to prevent FPDF font errors."""
    if not text: return ""
    # Only keep characters that are supported by Latin-1 (standard FPDF fonts)
    return "".join(c for c in str(text) if ord(c) < 256)

class TripzzaTicketPDF(FPDF):
    def header(self):
        # Premium Dark Header
        self.set_fill_color(10, 15, 30)  # Deep Midnight Blue
        self.rect(0, 0, 210, 50, 'F')
        
        # Logo placeholder text
        self.set_text_color(255, 115, 0)  # Tripzza Orange
        self.set_font('Helvetica', 'B', 28)
        self.cell(0, 25, 'TRIPZZA TOURS', ln=True, align='C')
        
        self.set_text_color(200, 200, 200)
        self.set_font('Helvetica', 'I', 10)
        self.cell(0, 5, 'EXPEDITION AUTHORIZATION & BOARDING PASS', ln=True, align='C')
        self.ln(20)

    def footer(self):
        self.set_y(-25)
        self.set_font('Helvetica', 'I', 8)
        self.set_text_color(150, 150, 150)
        self.cell(0, 10, 'Tripzza Tours - Curating the world\'s most breathtaking journeys.', 0, 0, 'C')
        self.ln(5)
        self.cell(0, 10, f'Digital Document ID: TPZ-{datetime.now().strftime("%Y%m%d%H%M%S")} | Generated: {datetime.now().strftime("%d %b %Y, %H:%M")}', 0, 0, 'C')

def generate_ticket_pdf(data):
    pdf = TripzzaTicketPDF()
    pdf.add_page()
    
    booking = data['booking']
    trans = data.get('transport') or {}
    
    # 1. Main Booking ID Section
    pdf.set_font('Helvetica', 'B', 16)
    pdf.set_text_color(30, 30, 30)
    pdf.set_fill_color(255, 245, 235)  # Soft Orange Tint
    pdf.cell(0, 15, f' OFFICIAL BOARDING PASS: REFB{booking["b_id"]} ', fill=True, ln=True, align='C')
    pdf.ln(10)
    
    # 2. Information Grid
    def draw_info_box(title, value, x, y, w, h):
        pdf.set_xy(x, y)
        pdf.set_font('Helvetica', 'B', 9)
        pdf.set_text_color(120, 120, 120)
        pdf.cell(w, 5, title.upper(), ln=True)
        pdf.set_x(x)
        pdf.set_font('Helvetica', 'B', 12)
        pdf.set_text_color(0, 0, 0)
        pdf.cell(w, 7, str(value), ln=True)

    y_start = pdf.get_y()
    draw_info_box('Traveler Name', clean_text(booking.get('full_name', 'Valued Guest')), 10, y_start, 90, 15)
    draw_info_box('Departure Date', clean_text(booking.get('s_date', 'Confirmed')), 110, y_start, 90, 15)
    
    pdf.ln(10)
    y_start = pdf.get_y()
    draw_info_box('Transport Type', clean_text(trans.get('transport_type', 'Holiday Package')), 10, y_start, 90, 15)
    draw_info_box('Reference #', clean_text(trans.get('transport_number', f'REFB{booking["b_id"]}')), 110, y_start, 90, 15)
    
    pdf.ln(10)
    y_start = pdf.get_y()
    draw_info_box('Class / Tier', clean_text(trans.get('travel_class', 'Premium Comfort')), 10, y_start, 90, 15)
    draw_info_box('Seat Allocation', clean_text(trans.get('seat_numbers') or 'Contact Support'), 110, y_start, 90, 15)
    
    pdf.ln(15)
    
    # 3. Origin - Destination Highlight
    pdf.set_fill_color(245, 245, 247)
    pdf.rect(10, pdf.get_y(), 190, 35, 'F')
    
    pdf.set_xy(15, pdf.get_y() + 5)
    pdf.set_font('Helvetica', 'B', 10)
    pdf.set_text_color(100, 100, 100)
    pdf.cell(85, 5, 'FROM / ORIGIN', align='L')
    pdf.cell(90, 5, 'TO / DESTINATION', align='R')
    pdf.ln(8)
    
    pdf.set_x(15)
    pdf.set_font('Helvetica', 'B', 20)
    pdf.set_text_color(255, 115, 0)
    pdf.cell(85, 12, str(trans.get('departure_city', 'ORIGIN')), align='L')
    
    # Draw an arrow or icon
    pdf.set_font('Helvetica', 'B', 15)
    pdf.set_text_color(150, 150, 150)
    pdf.set_xy(95, pdf.get_y())
    pdf.cell(20, 12, '>>>', align='C')
    
    pdf.set_xy(110, pdf.get_y())
    pdf.set_font('Helvetica', 'B', 20)
    pdf.set_text_color(255, 115, 0)
    pdf.cell(90, 12, str(trans.get('destination_city', 'DESTINATION')), align='R')
    
    pdf.ln(25)
    
    # 4. Logistics Details
    pdf.set_font('Helvetica', 'B', 12)
    pdf.set_text_color(0, 0, 0)
    pdf.cell(0, 10, 'LOGISTICS & OPERATIONS', ln=True)
    pdf.set_font('Helvetica', '', 10)
    pdf.set_text_color(60, 60, 60)
    
    logistics = clean_text(booking.get('description', ''))
    if trans.get('transport_description'):
        logistics += "\n" + clean_text(trans['transport_description'])
    
    if logistics:
        pdf.multi_cell(0, 6, logistics)
    else:
        pdf.cell(0, 10, 'Detailed logistics manifest will be sent via SMS/Email 24h prior to departure.', ln=True)
    
    pdf.ln(10)
    
    # 5. Instructions Box
    pdf.set_fill_color(255, 255, 255)
    pdf.set_draw_color(220, 220, 220)
    pdf.rect(10, pdf.get_y(), 190, 30, 'D')
    
    pdf.set_xy(15, pdf.get_y() + 5)
    pdf.set_font('Helvetica', 'B', 10)
    pdf.set_text_color(0, 0, 0)
    pdf.cell(0, 6, 'TRAVEL ADVISORY & CHECK-IN', ln=True)
    pdf.set_font('Helvetica', '', 9)
    pdf.set_text_color(80, 80, 80)
    pdf.multi_cell(0, 5, "- Carry this Digital Pass and a Govt-issued Photo ID.\n- Arrive at the boarding point 60 mins before departure.\n- Tripzza Hotline: 1800-TRIPZZA (Available 24/7)")

    buffer = io.BytesIO()
    pdf.output(buffer)
    return buffer.getvalue()

def generate_invoice_pdf(data):
    pdf = TripzzaTicketPDF()
    pdf.add_page()
    
    booking = data['booking']
    travelers = data.get('travelers') or []
    trans = data.get('transport') or {}
    
    pdf.set_font('Helvetica', 'B', 20)
    pdf.set_text_color(0, 0, 0)
    pdf.cell(0, 15, 'OFFICIAL TAX INVOICE', ln=True, align='L')
    pdf.set_draw_color(255, 115, 0)
    pdf.line(10, pdf.get_y(), 200, pdf.get_y())
    pdf.ln(10)
    
    # Details Grid
    pdf.set_font('Helvetica', 'B', 10)
    pdf.set_text_color(120, 120, 120)
    pdf.cell(95, 5, 'ISSUED TO:')
    pdf.cell(95, 5, 'INVOICE DETAILS:')
    pdf.ln(6)
    
    pdf.set_font('Helvetica', 'B', 11)
    pdf.set_text_color(0, 0, 0)
    pdf.cell(95, 5, clean_text(booking.get('full_name', 'Valued Customer')))
    pdf.cell(95, 5, f'Invoice #: INV-{booking["b_id"]}')
    pdf.ln(5)
    
    pdf.set_font('Helvetica', '', 10)
    pdf.cell(95, 5, clean_text(booking.get('user_email', 'contact@tripzza.com')))
    pdf.cell(95, 5, f'Date: {datetime.now().strftime("%d %b %Y")}')
    pdf.ln(5)
    pdf.cell(95, 5, clean_text(booking.get('user_phone', 'No Phone Record')))
    pdf.cell(95, 5, f'Booking Ref: REFB{booking["b_id"]}')
    pdf.ln(15)
    
    # helper for safe float
    def to_f(val):
        try: return float(val or 0)
        except: return 0.0

    # 2. Services Table
    pdf.set_fill_color(30, 30, 30)
    pdf.set_text_color(255, 255, 255)
    pdf.set_font('Helvetica', 'B', 10)
    pdf.cell(110, 10, ' SERVICE DESCRIPTION', 0, 0, 'L', True)
    pdf.cell(40, 10, ' TRAVELERS', 0, 0, 'C', True)
    pdf.cell(40, 10, ' TOTAL (INR)', 0, 1, 'C', True)
    
    pdf.set_text_color(0, 0, 0)
    pdf.set_font('Helvetica', '', 10)
    pdf.cell(110, 12, f' {clean_text(booking.get("p_name", "Custom Package Reservation"))}', 'B', 0, 'L')
    pdf.cell(40, 12, f' {booking.get("num_of_person", 1)} Pax', 'B', 0, 'C')
    pdf.set_font('Helvetica', 'B', 10)
    pdf.cell(40, 12, f' {to_f(booking.get("total_amount", 0)):,.2f}', 'B', 1, 'C')
    pdf.ln(10)
    
    # 3. Financial Breakdown
    pdf.set_x(120)
    pdf.set_font('Helvetica', 'B', 10)
    pdf.set_text_color(100, 100, 100)
    pdf.cell(40, 8, 'Base Amount:')
    pdf.set_text_color(0, 0, 0)
    pdf.cell(30, 8, f' {to_f(booking.get("amount", 0)):,.2f}', ln=True, align='R')
    
    pdf.set_x(120)
    pdf.set_text_color(100, 100, 100)
    pdf.cell(40, 8, 'GST (5%):')
    pdf.set_text_color(0, 0, 0)
    pdf.cell(30, 8, f' {to_f(booking.get("tax", 0)):,.2f}', ln=True, align='R')
    
    t_price = to_f(trans.get('price', 0))
    if t_price > 0:
        pdf.set_x(120)
        pdf.set_text_color(100, 100, 100)
        pdf.cell(40, 8, 'Transport:')
        pdf.set_text_color(0, 0, 0)
        pdf.cell(30, 8, f' {t_price:,.2f}', ln=True, align='R')
    
    pdf.set_x(120)
    pdf.set_draw_color(0, 0, 0)
    pdf.line(130, pdf.get_y(), 200, pdf.get_y())
    pdf.set_font('Helvetica', 'B', 12)
    pdf.cell(40, 12, 'GRAND TOTAL:')
    pdf.set_text_color(255, 115, 0)
    pdf.cell(30, 12, f' INR {to_f(booking.get("total_amount", 0)):,.2f}', ln=True, align='R')
    
    pdf.ln(20)
    
    # 4. Manifest Snippet
    pdf.set_font('Helvetica', 'B', 12)
    pdf.set_text_color(0, 0, 0)
    pdf.cell(0, 10, 'TRAVELER MANIFEST SUMMARY', ln=True)
    pdf.set_font('Helvetica', '', 9)
    pdf.set_text_color(60, 60, 60)
    for i, t in enumerate(travelers):
        pdf.cell(0, 6, clean_text(f"{i+1}. {t['full_name']} ({t['age']}y - {t['gender']})"), ln=True)
        
    buffer = io.BytesIO()
    pdf.output(buffer)
    return buffer.getvalue()
