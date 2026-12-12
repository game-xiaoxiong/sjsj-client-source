package func.barracks.godCamp.teamRank
{
   import data.GameData;
   import data.PlayerData;
   import data.friendData.FriendRoleData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.options.OptionsControl;
   import ui.prompt.PromptControl;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import wx.core.UIComponent;
   
   public class WeekStarGrid extends UIComponent
   {
      
      private static const DATE_STR:Array = ["","周一","周二","周三","周四","周五","周六","周日"];
      
      private var m_content:MovieClip;
      
      private var m_txtName:F_label;
      
      private var m_txtCount:F_label;
      
      private var m_txtTime:F_label;
      
      private var m_btnAdd:SimpleButton;
      
      private var m_index:int;
      
      private var m_data:Array;
      
      private var m_friendRoleData:FriendRoleData;
      
      public function WeekStarGrid(param1:int, param2:MovieClip)
      {
         super();
         m_content = param2;
         m_index = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         this.m_content.visible = false;
         m_txtName = new F_label(m_content["fla_txtName"]);
         m_txtTime = new F_label(m_content["fla_txtDate"]);
         m_txtCount = new F_label(m_content["fla_txtValue"]);
         m_txtName.textField.mouseEnabled = true;
         m_txtName.textField.selectable = false;
         m_txtName.textField.addEventListener("click",onShowOption);
         m_btnAdd = m_content["fla_btnAdd"] as SimpleButton;
         m_btnAdd.addEventListener("click",onAddFriendClick);
      }
      
      private function onAddFriendClick(param1:MouseEvent) : void
      {
         if(this.m_friendRoleData)
         {
            PromptControl.getInstance().autoDestroyText("已经是好友");
            return;
         }
         OptionsControl.getInstance().addFriendHandler(this.m_data[2],this.m_data[1]);
      }
      
      private function onShowOption(param1:MouseEvent) : void
      {
         var _loc2_:PlayerData = null;
         if(m_data)
         {
            _loc2_ = new PlayerData();
            _loc2_.id = m_data[1];
            _loc2_.name = m_data[2];
            OptionsControl.getInstance().showList(3,_loc2_);
         }
      }
      
      private function getPlayerLink(param1:String) : String
      {
         var _loc2_:String = "<a href=\"event:" + ("0," + param1) + "\">";
         var _loc3_:String = "</a>";
         return _loc2_ + param1 + _loc3_;
      }
      
      public function setData(param1:Array) : void
      {
         m_data = param1;
         if(param1)
         {
            this.m_txtName.htmlText = getPlayerLink(param1[2]);
            this.m_txtTime.text = DATE_STR[param1[0]];
            this.m_txtCount.text = param1[3];
            m_friendRoleData = GameData.g_friendList.getValue(this.m_data[2]);
            if(m_friendRoleData)
            {
               this.m_btnAdd.filters = ColorTool.FILTER_GREY_COLOR;
            }
            else
            {
               this.m_btnAdd.filters = null;
            }
            this.m_content.visible = true;
         }
         else
         {
            this.m_content.visible = false;
         }
      }
   }
}

