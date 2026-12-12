package func.fairyLand
{
   import control.load.ResetBitmap;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import utils.ColorTool;
   import utils.CommonUtils;
   import utils.DateManage;
   
   public class SuiXuFindItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_mcState:MovieClip;
      
      private var m_mcTime:MovieClip;
      
      private var m_txtTime:TextField;
      
      private var m_mcLock:MovieClip;
      
      private var m_avatar:ResetBitmap;
      
      private var m_mcSoulHolder:MovieClip;
      
      private var m_data:Object;
      
      private var passId:int;
      
      private var rewardIdList:Array;
      
      private var m_list:Array;
      
      private var distanceOpenDay:String;
      
      private var m_lockState:Boolean = true;
      
      public function SuiXuFindItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         m_data = FairyLandControl.getInstance().getAdventureDataById(m_index);
         passId = int(m_data["AdventureId"]);
         m_mcState = m_content["fla_mcState"];
         m_mcState.gotoAndStop(1);
         m_mcState.filters = ColorTool.FILTER_GREY_COLOR;
         m_mcTime = m_content["fla_mcDate"];
         m_txtTime = m_mcTime["fla_txtDate"];
         m_mcLock = m_content["fla_mcLock"];
         m_avatar = new ResetBitmap();
         m_mcSoulHolder = m_content["fla_mcAvatarHolder"] as MovieClip;
         m_mcSoulHolder.addChild(m_avatar);
         m_mcSoulHolder.filters = ColorTool.FILTER_GREY_COLOR;
         m_avatar.getBitmapDataByStr(m_data["SoulId"]);
         m_content.addEventListener("click",onOpenPass);
      }
      
      private function onOpenPass(param1:MouseEvent) : void
      {
         FairyLandControl.getInstance().openPass(m_index,m_lockState);
      }
      
      public function update() : void
      {
         m_list = FairyLandControl.getInstance().m_adventureList;
         if(m_list.length == 0)
         {
            return;
         }
         var _loc1_:int = DateManage.getInstance().getTime().time / 1000;
         if(m_list[m_index - 1][0] <= _loc1_)
         {
            m_lockState = false;
            m_mcSoulHolder.filters = null;
            m_mcState.filters = null;
            if(m_list[m_index - 1][1])
            {
               m_txtTime.text = "已通关";
               m_mcState.gotoAndStop(1);
            }
            else
            {
               m_txtTime.text = "已开启";
               m_mcState.gotoAndStop(2);
            }
         }
         else
         {
            m_lockState = true;
            m_mcSoulHolder.filters = ColorTool.FILTER_GREY_COLOR;
            m_mcState.filters = ColorTool.FILTER_GREY_COLOR;
            m_mcState.gotoAndStop(1);
            m_txtTime.text = CommonUtils.getChangeTimeFormat(m_list[m_index - 1][0],5) + "开启";
         }
         m_mcLock.visible = m_lockState;
      }
   }
}

