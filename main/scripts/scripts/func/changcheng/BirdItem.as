package func.changcheng
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import utils.DateManage;
   
   public class BirdItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_mcEgg:MovieClip;
      
      private var m_mcBird:MovieClip;
      
      private var m_txtTime:TextField;
      
      private var m_btnFly:SimpleButton;
      
      private var m_btnIncubate:SimpleButton;
      
      private var _obj:Object;
      
      private var m_incubateTime:int;
      
      private var COUNT:String;
      
      private var m_leftTime:int;
      
      private var m_data:Array;
      
      private var _currentState:int = 0;
      
      private var _quality:int = 1;
      
      private var _endTime:int;
      
      public function BirdItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         m_mcEgg = m_content["fla_mcEgg"];
         m_mcEgg.gotoAndStop(1);
         m_mcBird = m_content["fla_mcBird"];
         m_mcBird.gotoAndStop(1);
         m_mcBird.visible = false;
         m_btnFly = m_content["fla_btnFly"];
         m_btnFly.addEventListener("click",onOpenLetterPanel);
         m_btnIncubate = m_content["fla_btnIncubate"];
         m_btnIncubate.addEventListener("click",onIncubate);
         m_txtTime = m_content["fla_textTime"];
         m_txtTime.text = "0";
      }
      
      private function onIncubate(param1:MouseEvent) : void
      {
         ChangChengSend.requestLetter(1,m_index);
      }
      
      private function onOpenLetterPanel(param1:MouseEvent) : void
      {
         ChangChengControl.getInstance().openLetterPanel(_quality,m_index);
      }
      
      public function update() : void
      {
         _obj = ChangChengControl.getInstance().g_lArr[0];
         this.COUNT = _obj["EggTime"];
         m_incubateTime = this.COUNT.split(",")[m_index - 1];
         var _loc1_:Array = ChangChengControl.getInstance().m_birdInfoList;
         var _loc2_:int = DateManage.getInstance().getTime().time / 1000;
         if(_loc1_.length > 0)
         {
            m_data = _loc1_[m_index - 1];
            if(m_data != null)
            {
               _quality = m_data[0];
               _currentState = m_data[1];
               _endTime = m_data[2];
               m_leftTime = _endTime - _loc2_;
            }
         }
         m_mcEgg.gotoAndStop(_quality);
         m_mcBird.gotoAndStop(_quality);
         if(_currentState == 0)
         {
            m_mcEgg.visible = true;
            m_mcBird.visible = false;
            m_btnIncubate.visible = true;
            m_btnFly.visible = false;
            m_txtTime.text = "";
         }
         if(_currentState == 1)
         {
            m_mcEgg.visible = m_leftTime > 0;
            m_mcBird.visible = m_leftTime <= 0;
            m_btnIncubate.visible = false;
            m_btnFly.visible = m_leftTime <= 0;
            m_txtTime.text = this.getTimeEnd(m_leftTime);
         }
         if(_currentState == 2)
         {
            m_mcEgg.visible = false;
            m_mcBird.visible = true;
            m_btnIncubate.visible = false;
            m_btnFly.visible = false;
            m_txtTime.text = "已放飞";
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
         var _loc4_:int = int(ChangChengControl.getInstance().eggList[m_index - 1]);
         if(_loc3_ == 0 && _loc5_ == 0 && _loc4_ == 0)
         {
            ChangChengSend.requestAllData();
            ChangChengControl.getInstance().eggList[m_index - 1] = 1;
         }
         return _loc7_;
      }
   }
}

