package func.childrensday.makeZongzi
{
   import control.load.ResetBitmap;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import func.childrensday.ChildrensDayData;
   import uiComponent.text.F_label;
   
   public class OneMeterialItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_mcIconHolder:MovieClip;
      
      private var m_textCount:F_label;
      
      private var m_resetBitmap:ResetBitmap;
      
      public function OneMeterialItem(param1:int, param2:MovieClip)
      {
         super();
         m_index = param1;
         m_content = param2;
         initName();
      }
      
      public function initName() : void
      {
         var _loc1_:PropBaseData = null;
         m_mcIconHolder = m_content["fla_mcIconHolder"];
         m_textCount = new F_label(m_content["fla_textCount"] as TextField);
         if(this.m_index >= 0 && this.m_index < 7)
         {
            _loc1_ = GameData.g_propList.getProp(this.m_index + 30025);
            m_resetBitmap = new ResetBitmap(_loc1_.icon);
            m_mcIconHolder.addChild(m_resetBitmap);
         }
         else
         {
            this.m_content.visible = false;
         }
      }
      
      public function refresh() : void
      {
         var _loc1_:int = int(ChildrensDayData.materialArr[this.m_index]);
         this.m_textCount.text = "x" + _loc1_;
      }
   }
}

