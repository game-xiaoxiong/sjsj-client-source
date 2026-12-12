package func.dragonVally.ui.dragonValley.dragonMedal
{
   import control.data.DataBackpackControl;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.fashionRoom.FashionDataControl;
   import net.protocol.activity.laborday.LabordaySend;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class MedalRewardItem
   {
      
      public static const TYPE_TOTAL:int = 1;
      
      public static const TYPE_SINGLE:int = 2;
      
      public static const TYPE_SUNCE:int = 3;
      
      private var m_content:MovieClip;
      
      private var m_type:int;
      
      private var m_data:Object;
      
      private var m_icon:F_absGrid;
      
      private var m_get:F_button;
      
      private var m_got:MovieClip;
      
      private var m_hint:TextField;
      
      private var m_describe:F_label;
      
      private var m_goNow:SimpleButton;
      
      public function MedalRewardItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_type = param2;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_icon = new F_absGrid(0,m_content["fla_mcIcon"] as MovieClip);
         m_get = new F_button(m_content["fla_btnGet"] as SimpleButton);
         m_get.addEventListener("click",onGet);
         m_got = m_content["fla_mcGot"] as MovieClip;
         m_hint = m_content["fla_txtHint"] as TextField;
         if(m_content["fla_txtDescribe"])
         {
            m_describe = new F_label(m_content["fla_txtDescribe"] as TextField);
         }
         if(m_type == 2)
         {
            m_content.addEventListener("mouseOver",onOver);
            m_goNow = m_content["fla_btnGoNow"] as SimpleButton;
            m_goNow.addEventListener("click",onGoNow);
         }
      }
      
      private function onGoNow(param1:MouseEvent) : void
      {
         if(m_data["type"])
         {
            int(m_data["type"]);
         }
      }
      
      private function onOver(param1:MouseEvent) : void
      {
      }
      
      private function onGet(param1:MouseEvent) : void
      {
         switch(m_type - 1)
         {
            case 0:
               requestNumBadgeReward();
               break;
            case 1:
               requestBadgeReward();
         }
      }
      
      private function requestNumBadgeReward() : void
      {
         if(!m_data["reward"][0])
         {
            PromptControl.getInstance().autoDestroyText("奖励物品不存在");
            return;
         }
         if((m_data["reward"][0] as PropBaseData).isFashion && FashionDataControl.getInstance().getEmptyStationCount() < 1)
         {
            PromptControl.getInstance().autoDestroyText("背包已满");
         }
         else if(!(m_data["reward"][0] as PropBaseData).isFashion && DataBackpackControl.getInstance().getEmptyStationCount() < 1)
         {
            PromptControl.getInstance().autoDestroyText("背包已满");
         }
         else
         {
            LabordaySend.requestNumBadgeReward(m_data["id"]);
         }
      }
      
      private function requestBadgeReward() : void
      {
         if(MedalControl.getInstance().orbment_badge_count >= 999)
         {
            PromptControl.getInstance().autoDestroyText("任性徽章数目已达上限");
         }
         else
         {
            LabordaySend.requestBadgeReward(m_data["id"]);
         }
      }
      
      public function set data(param1:Array) : void
      {
         var _loc2_:int = 0;
         var _loc3_:String = null;
         if(m_goNow)
         {
            m_goNow.visible = false;
         }
         if(!param1)
         {
            m_content.visible = false;
            return;
         }
         _loc2_ = 0;
         while(_loc2_ < param1.length)
         {
            if(param1[_loc2_]["status"] != 2)
            {
               m_data = param1[_loc2_];
               break;
            }
            _loc2_++;
         }
         if(_loc2_ == param1.length)
         {
            m_data = param1[param1.length - 1];
         }
         m_content.visible = true;
         m_icon.addOrUpdateIcon(m_data["reward"][0] as PropBaseData);
         if(m_describe && m_data["describe"])
         {
            m_describe.text = m_data["describe"];
         }
         switch(int(m_data["status"]))
         {
            case 0:
               if(m_type == 1 && m_hint)
               {
                  m_get.enabled = false;
                  m_get.visible = true;
                  m_got.visible = false;
                  _loc3_ = MedalControl.getInstance().condition_finished_count + "/" + m_data["id"];
                  m_hint.htmlText = "<b><font color=\'#ff0000\'>" + _loc3_ + "</font></b>";
               }
               else
               {
                  switch(int(m_data["canReward"]))
                  {
                     case 0:
                        m_get.enabled = false;
                        m_get.visible = true;
                        m_got.visible = false;
                        if(m_type == 1 && m_hint)
                        {
                           _loc3_ = MedalControl.getInstance().condition_finished_count + "/" + m_data["id"];
                           m_hint.htmlText = "<b><font color=\'#ff0000\'>" + _loc3_ + "</font></b>";
                        }
                        break;
                     case 1:
                        m_get.enabled = true;
                        m_get.visible = true;
                        m_got.visible = false;
                        if(m_type == 1 && m_hint)
                        {
                           _loc3_ = MedalControl.getInstance().condition_finished_count + "/" + m_data["id"];
                           m_hint.htmlText = "<b><font color=\'#00ff00\'>" + _loc3_ + "</font></b>";
                        }
                  }
               }
               break;
            case 1:
               if(m_type == 1 && m_hint)
               {
                  m_get.enabled = true;
                  m_get.visible = true;
                  m_got.visible = false;
                  _loc3_ = MedalControl.getInstance().condition_finished_count + "/" + m_data["id"];
                  m_hint.htmlText = "<b><font color=\'#00ff00\'>" + _loc3_ + "</font></b>";
               }
               break;
            case 2:
               m_get.visible = false;
               m_got.visible = true;
               if(m_type == 1 && m_hint)
               {
                  m_hint.htmlText = "";
               }
         }
      }
      
      public function set select(param1:Boolean) : void
      {
      }
   }
}

