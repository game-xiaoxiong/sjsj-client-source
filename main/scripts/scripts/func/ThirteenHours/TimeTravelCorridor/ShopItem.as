package func.ThirteenHours.TimeTravelCorridor
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   
   public class ShopItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_mcType:MovieClip;
      
      private var m_mcQuality:MovieClip;
      
      private var m_txtDesc:TextField;
      
      private var m_btnBuy1:SimpleButton;
      
      private var m_btnBuy2:SimpleButton;
      
      private var filter:Array = [new GlowFilter(16777215,0.4,20,20,6,1,true)];
      
      private var ATTR:Array = ["攻击","暴击","回蓝","防御","速度","减CD"];
      
      private var m_buffId:int = 0;
      
      public function ShopItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         m_mcType = m_content["fla_mcAttrType"];
         m_mcType.gotoAndStop(1);
         m_mcQuality = m_content["fla_mcAttrQuality"];
         m_mcQuality.gotoAndStop(1);
         m_txtDesc = m_content["fla_txtAttrDesc"];
         m_btnBuy1 = m_content["fla_btnBuy1"];
         m_btnBuy1.addEventListener("click",onBuy);
         m_btnBuy2 = m_content["fla_btnBuy2"];
         m_btnBuy2.addEventListener("click",onBuy);
         m_content.addEventListener("mouseOver",onMouseOver);
         m_content.addEventListener("mouseOut",onMouseOut);
      }
      
      private function onBuy(param1:MouseEvent) : void
      {
         TimeTravelCorridorSend.requsetSetBuff(m_index);
      }
      
      public function update(param1:int) : void
      {
         var _loc2_:Array = TimeTravelCorridorControl.getInstance().getAttrInfoByBuffId(param1);
         m_mcType.gotoAndStop(_loc2_[0]);
         m_mcQuality.gotoAndStop(_loc2_[1] + 1);
         m_txtDesc.text = ATTR[int(_loc2_[0] - 1)] + "+" + _loc2_[2];
         if(_loc2_[1] + 1 == 1)
         {
            m_btnBuy1.visible = true;
            m_btnBuy2.visible = false;
         }
         else
         {
            m_btnBuy1.visible = false;
            m_btnBuy2.visible = true;
         }
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         m_content.filters = filter;
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         m_content.filters = null;
      }
   }
}

