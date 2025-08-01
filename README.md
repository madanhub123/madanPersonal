# System Installation Form PDF Generator

This project provides a complete solution for generating PDF versions of System Installation Forms in Salesforce using Visualforce pages and the existing `SciSystemInstallationFormCtrl` Apex controller.

## Overview

The solution consists of three main components:

1. **SystemInstallationFormPDF.page** - The main Visualforce page that renders the form as a PDF
2. **SystemInstallationFormPDFController.cls** - The Apex controller that interfaces with the original `SciSystemInstallationFormCtrl`
3. **SystemInstallationFormDemo.page** - A demo page with instructions and testing interface

## Features

- ✅ **PDF Rendering**: Automatically renders as PDF using `renderAs="PDF"`
- ✅ **Professional Styling**: Clean, branded appearance suitable for business documents
- ✅ **Dynamic Content**: Displays all form sections based on metadata configuration
- ✅ **Field Type Support**: Handles text fields, checkboxes, signatures, file uploads, and more
- ✅ **Error Handling**: Comprehensive error handling and validation
- ✅ **Opportunity Integration**: Shows opportunity and account information
- ✅ **Page Layout**: A4 format with proper margins, headers, and footers
- ✅ **Responsive Design**: Adapts to different content lengths

## Usage

### Basic PDF Generation

To generate a PDF, navigate to:

```
/apex/SystemInstallationFormPDF?opportunityId=YOUR_OPPORTUNITY_ID
```

### With System Installation Record

```
/apex/SystemInstallationFormPDF?opportunityId=YOUR_OPPORTUNITY_ID&systemInstallationId=YOUR_SYSTEM_INSTALLATION_ID
```

### Testing Interface

Use the demo page for easy testing:

```
/apex/SystemInstallationFormDemo
```

## Parameters

| Parameter | Required | Description |
|-----------|----------|-------------|
| `opportunityId` | Yes | The Salesforce ID of the Opportunity record |
| `systemInstallationId` | No | The Salesforce ID of a specific System Installation record |

## Files Created

### 1. SystemInstallationFormPDF.page

The main Visualforce page with:
- PDF rendering configuration
- Professional CSS styling
- Dynamic content sections
- Error handling displays
- Header and footer information

### 2. SystemInstallationFormPDFController.cls

Apex controller that:
- Calls the original `SciSystemInstallationFormCtrl.getSystemInstallationInformation()` method
- Processes and formats data for PDF display
- Handles error conditions gracefully
- Provides helper methods for the Visualforce page

### 3. SystemInstallationFormDemo.page

Demo page featuring:
- Instructions for PDF generation
- Interactive testing interface
- URL examples and parameter documentation
- SLDS styling for modern UI

## Key Features Explained

### PDF Styling

The PDF uses professional styling with:
- A4 page format with 0.5-inch margins
- Company branding colors (#003366)
- Proper typography and spacing
- Status badges with color coding
- Signature lines for approvals

### Dynamic Content Rendering

The solution handles all field types from the original controller:
- **Text Fields**: Simple input fields with labels
- **Checkboxes**: Visual checkboxes (☑/☐) with labels
- **Signatures**: Signature lines with date fields
- **File Uploads**: File upload status indicators
- **Picklists**: Selected values display
- **Display Fields**: Section headers and information

### Error Handling

Comprehensive error handling includes:
- Parameter validation
- Exception catching and logging
- User-friendly error messages
- Graceful degradation when data is missing

### Page Structure

The PDF is organized into logical sections:
1. **Header**: Title, opportunity info, document metadata
2. **System Installation Info**: Record details and status
3. **Dynamic Sections**: Form sections organized by screen number
4. **Footer**: Generation timestamp

## Integration with Original Controller

The solution seamlessly integrates with your existing `SciSystemInstallationFormCtrl` by:
- Calling the `getSystemInstallationInformation()` method
- Using the same data structures (`SciSystemInstallationFormHelper` classes)
- Maintaining compatibility with existing metadata configurations
- Preserving all field mappings and business logic

## Deployment Instructions

1. Deploy the Apex controller:
   ```
   SystemInstallationFormPDFController.cls
   ```

2. Deploy the Visualforce pages:
   ```
   SystemInstallationFormPDF.page
   SystemInstallationFormDemo.page
   ```

3. Ensure proper permissions:
   - Apex class access for target users
   - Visualforce page access
   - Read access to Opportunity and System_Installation__c objects

## Testing

1. Navigate to `/apex/SystemInstallationFormDemo`
2. Enter a valid Opportunity ID
3. Click "Generate PDF" to test the functionality
4. Verify the PDF renders correctly with all form data

## Customization Options

### Styling

Modify the CSS in `SystemInstallationFormPDF.page` to:
- Change colors and branding
- Adjust fonts and spacing
- Modify page layout and margins

### Content

Customize the controller to:
- Add additional data fields
- Modify section organization
- Include custom business logic

### Metadata

The solution respects all existing metadata configurations in `System_Installation_Setting__mdt`.

## Troubleshooting

### Common Issues

1. **"Opportunity ID is required"**: Ensure the `opportunityId` parameter is provided in the URL
2. **"Opportunity is invalid"**: Verify the Opportunity ID exists and is accessible
3. **Empty PDF**: Check that the opportunity has associated system installation data
4. **Styling issues**: Verify CSS compatibility with PDF rendering engine

### Debug Mode

Add `&debug=1` to the URL for additional debugging information.

## Support

For issues or questions:
1. Check the error messages displayed on the PDF
2. Review the Apex debug logs
3. Verify all dependencies are properly deployed
4. Ensure proper object and field-level security

---

**Note**: This solution requires the existing `SciSystemInstallationFormCtrl` and `SciSystemInstallationFormHelper` classes to be present in your Salesforce org.
