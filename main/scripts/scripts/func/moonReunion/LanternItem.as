package func.moonReunion
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import utils.ColorTool;
   import utils.DateManage;
   
   public class LanternItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_animation:MovieClip;
      
      private var m_mcLantern:MovieClip;
      
      private var m_mcLeftTime:MovieClip;
      
      private var m_txtLeftTime:TextField;
      
      private var m_btnLantern:SimpleButton;
      
      private var m_btnGetreward:SimpleButton;
      
      private var state:int;
      
      private var m_leftTime:int;
      
      public function LanternItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         m_animation = m_content["fla_mcLanternAnimation"];
         m_animation.gotoAndStop(1);
         m_animation.filters = ColorTool.FILTER_GREY_COLOR;
         m_btnLantern = m_content["fla_btnLantern"];
         m_btnLantern.visible = false;
         m_btnLantern.addEventListener("click",onBtnClick1);
         m_btnLantern.filters = ColorTool.FILTER_GREY_COLOR;
         m_btnGetreward = m_content["fla_btnGetReward"];
         m_btnGetreward.visible = false;
         m_btnGetreward.addEventListener("click",onBtnClick2);
         m_mcLeftTime = m_content["fla_mcLeftTime"];
         m_mcLeftTime.visible = false;
         m_txtLeftTime = m_mcLeftTime["fla_textLeftTime"];
         m_txtLeftTime.text = "";
      }
      
      private function onBtnClick1(param1:MouseEvent) : void
      {
         MoonReunionSend.requestLaternReward(1,m_index);
      }
      
      private function onBtnClick2(param1:MouseEvent) : void
      {
         MoonReunionSend.requestLaternReward(2,m_index);
      }
      
      public function setData() : void
      {
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:int = DateManage.getInstance().getTime().time / 1000;
         var _loc3_:Array = MoonReunionControl.getInstance().m_laternList;
         if(_loc3_.length > 0 && _loc3_ != null)
         {
            _loc1_ = 0;
            while(_loc1_ < _loc3_.length)
            {
               state = _loc3_[m_index - 1][1];
               _loc2_ = int(_loc3_[m_index - 1][2]);
               m_leftTime = _loc2_ - _loc4_;
               _loc1_++;
            }
         }
         if(state == 0)
         {
            m_animation.gotoAndStop(1);
            m_animation.filters = ColorTool.FILTER_GREY_COLOR;
            m_btnLantern.visible = true;
            m_btnGetreward.visible = false;
            m_mcLeftTime.visible = false;
         }
         else
         {
            m_btnLantern.visible = false;
            m_animation.filters = null;
            if(m_leftTime > 0)
            {
               m_btnGetreward.visible = false;
               m_mcLeftTime.visible = true;
               m_txtLeftTime.text = this.getTimeEnd(m_leftTime);
            }
            else
            {
               m_animation.gotoAndStop(1);
               m_btnGetreward.visible = true;
               m_mcLeftTime.visible = false;
            }
         }
         m_btnLantern.filters = ColorTool.FILTER_GREY_COLOR;
         if(MoonReunionControl.getInstance().m_materialCount1 > 0)
         {
            m_btnLantern.filters = null;
         }
      }
      
      private function getTimeEnd(param1:int) : String
      {
         var _loc5_:int = param1 % 60;
         var _loc3_:int = param1 / 60 % 60;
         var _loc2_:String = "";
         var _loc6_:String = "00";
         var _loc7_:String = "";
         if(_loc3_ > 0)
         {
            if(_loc3_.toString().length == 1)
            {
               _loc6_ = "0" + _loc3_.toString();
            }
            else
            {
               _loc6_ = _loc3_.toString();
            }
         }
         if(_loc5_ > 0)
         {
            if(_loc5_.toString().length == 1)
            {
               _loc2_ = "0" + _loc5_.toString();
            }
            else
            {
               _loc2_ = _loc5_.toString();
            }
         }
         else
         {
            _loc2_ = "00";
         }
         _loc7_ = _loc6_ + ":" + _loc2_;
         if(param1 <= 0)
         {
            _loc7_ = "0";
         }
         var _loc4_:int = int(MoonReunionControl.getInstance().eggList[m_index - 1]);
         if(_loc3_ == 0 && _loc5_ == 0 && _loc4_ == 0)
         {
            MoonReunionSend.requestAllData();
            MoonReunionControl.getInstance().eggList[m_index - 1] = 1;
         }
         return _loc7_;
      }
   }
}

