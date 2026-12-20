import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Dialog {
    id: dialog
    property QtObject theme
    property bool editing: false
    property var taskId: -1
    readonly property string normalizedTargetDate: taskManager.normalizedTargetDate(targetDateField.text)
    readonly property bool targetDateValid: targetDateField.text.trim().length === 0 || normalizedTargetDate.length > 0
    readonly property bool canSubmit: titleField.text.trim().length > 0 && targetDateValid

    modal: true
    anchors.centerIn: parent
    width: Math.min(540, parent ? parent.width - (mobilePlatform || mobilePreview ? 16 : 40) : 540)
    height: Math.min(520, parent ? parent.height - (mobilePlatform || mobilePreview ? 16 : 40) : 520)
    padding: 0
    closePolicy: Popup.CloseOnEscape
    background: Rectangle { radius: 18; color: theme.card; border.color: theme.border }

    DatePickerPopup {
        id: datePicker
        theme: dialog.theme
        focus: true
        onDateSelected: value => targetDateField.text = Qt.formatDate(value, "yyyy-MM-dd")
    }

    function openNew() {
        editing = false
        taskId = -1
        titleField.text = ""
        visionField.text = ""
        targetDateField.text = ""
        open()
        titleField.forceActiveFocus()
    }

    function openEdit(id) {
        const task = taskManager.getTask(id)
        if (!task || task.id === undefined) return
        editing = true
        taskId = id
        titleField.text = task.title
        visionField.text = task.description
        targetDateField.text = task.dueDate
        open()
        titleField.forceActiveFocus()
    }

    function submit() {
        if (!canSubmit) return
        const success = editing
            ? taskManager.updateLongTermTask(taskId, titleField.text, visionField.text, targetDateField.text)
            : taskManager.createLongTermTask(titleField.text, visionField.text, targetDateField.text)
        if (success) close()
    }

    contentItem: ColumnLayout {
        anchors.fill: parent
        anchors.margins: dialog.width < 460 ? 16 : 26
        spacing: dialog.width < 460 ? 10 : 15

        RowLayout {
            Layout.fillWidth: true
            ColumnLayout {
                Layout.fillWidth: true
                spacing: 3
                Text {
                    Layout.fillWidth: true
                    text: dialog.editing ? qsTr("Edit long-term task") : qsTr("Create a long-term task")
                    color: theme.text; font.pixelSize: dialog.width < 460 ? 20 : 23; font.weight: Font.Bold
                    wrapMode: Text.WordWrap
                }
                Text {
                    Layout.fillWidth: true
                    visible: dialog.width >= 440
                    text: qsTr("Turn a distant goal into a map you can act on.")
                    color: theme.muted; font.pixelSize: 13; wrapMode: Text.WordWrap
                }
            }
            RoundButton {
                text: "×"; flat: true; font.pixelSize: 22
                Accessible.name: qsTr("Close")
                onClicked: dialog.close()
            }
        }

        Text { text: qsTr("Goal name"); color: theme.text; font.pixelSize: 13; font.weight: Font.DemiBold }
        AppTextField {
            id: titleField; theme: dialog.theme; Layout.fillWidth: true
            placeholderText: qsTr("e.g. Finish my graduation project")
            maximumLength: 160; Accessible.name: qsTr("Goal name")
        }
        Text { text: qsTr("Why this matters"); color: theme.text; font.pixelSize: 13; font.weight: Font.DemiBold }
        ScrollView {
            Layout.fillWidth: true; Layout.preferredHeight: 110
            TextArea {
                id: visionField; padding: 12; wrapMode: TextEdit.Wrap
                color: theme.text; placeholderTextColor: theme.muted
                placeholderText: qsTr("Write down the result you want and the reason behind it.")
                background: Rectangle { radius: 10; color: theme.input; border.color: visionField.activeFocus ? theme.primary : theme.border }
            }
        }
        Text { text: qsTr("Target date (optional)"); color: theme.text; font.pixelSize: 13; font.weight: Font.DemiBold }
        RowLayout {
            Layout.fillWidth: true
            spacing: 8
            AppTextField {
                id: targetDateField
                theme: dialog.theme
                Layout.fillWidth: true
                placeholderText: qsTr("Year-month-day")
                Accessible.name: qsTr("Target date")
                onAccepted: dialog.submit()
            }
            AppButton {
                theme: dialog.theme
                text: qsTr("Calendar")
                primary: false
                implicitHeight: targetDateField.implicitHeight
                onClicked: datePicker.openFor(dialog.normalizedTargetDate)
            }
        }
        Text {
            visible: !dialog.targetDateValid
            Layout.fillWidth: true
            wrapMode: Text.WordWrap
            text: qsTr("Enter a valid date, such as 2027-4-21.")
            color: theme.danger; font.pixelSize: 11
        }
        Item { Layout.fillHeight: true }
        RowLayout {
            Layout.fillWidth: true
            Item { Layout.fillWidth: true }
            AppButton { theme: dialog.theme; text: qsTr("Cancel"); primary: false; onClicked: dialog.close() }
            AppButton {
                theme: dialog.theme
                text: dialog.editing ? qsTr("Save changes") : qsTr("Create map")
                enabled: dialog.canSubmit
                opacity: enabled ? 1 : 0.48
                onClicked: dialog.submit()
            }
        }
    }
}
