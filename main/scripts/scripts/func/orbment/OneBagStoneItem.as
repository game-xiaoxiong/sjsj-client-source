package func.orbment
{
   import control.load.ResetBitmap;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import utils.SWFUtils;
   
   public class OneBagStoneItem
   {
      
      private var m_content:MovieClip;
      
      private var m_textStoneLevel:F_label;
      
      private var m_textStoneName:F_label;
      
      private var m_textStoneCount:F_label;
      
      private var m_stoneType:ResetBitmap;
      
      private var m_btnSelectBar:F_button;
      
      private var m_mcMask:MovieClip;
      
      private var m_id:int;
      
      public function OneBagStoneItem(param1:MovieClip)
      {
         super();
         m_content = param1;
         initName();
      }
      
      private function initName() : void
      {
         this.m_content.mouseEnabled = false;
         m_textStoneLevel = new F_label(m_content["fla_textStoneLevel"] as TextField);
         m_textStoneName = new F_label(m_content["fla_textStoneName"] as TextField);
         m_textStoneCount = new F_label(m_content["fla_textStoneCount"] as TextField);
         m_mcMask = m_content["fla_mcMask"] as MovieClip;
         m_mcMask.mouseEnabled = false;
         m_mcMask.mouseChildren = false;
         m_mcMask.visible = false;
         m_stoneType = new ResetBitmap();
         SWFUtils.replaceDisplayObject(m_content["fla_mcStoneType"] as MovieClip,m_stoneType);
         m_btnSelectBar = new F_button(m_content["fla_btnSelectBar"] as SimpleButton);
         m_btnSelectBar.addEventListener("click",onClick);
         m_btnSelectBar.addEventListener("mouseOver",onMouseOver);
         m_btnSelectBar.addEventListener("mouseOut",onMouseOut);
      }
      
      public function resetData(param1:int) : void
      {
         var _loc3_:OneOrbmentStone = null;
         m_id = param1;
         var _loc2_:PropBaseData = GameData.g_propList.getProp(param1);
         if(_loc2_)
         {
            this.visible = true;
            _loc3_ = OrbmentConfig.getInstance().getStoneById(param1);
            if(!_loc3_)
            {
               this.visible = false;
               return;
            }
            this.m_stoneType.getBitmapDataByStr(OrbmentModule.STONE_NAME[_loc3_.color - 1]);
            this.m_textStoneName.text = _loc2_.name;
            this.m_textStoneLevel.text = "lv" + _loc3_.level.toString();
            this.m_textStoneCount.text = OrbmentModule.getInstance().getItemNum(param1).toString();
            if(OrbmentModule.getInstance().checkCanInlay(this.m_id) == 0)
            {
               this.m_mcMask.visible = false;
            }
            else
            {
               this.m_mcMask.visible = true;
            }
         }
         else
         {
            this.visible = false;
         }
      }
      
      public function onClick(param1:MouseEvent) : void
      {
         OrbmentModule.getInstance().requestSetItem(this.m_id);
      }
      
      public function onMouseOver(param1:MouseEvent) : void
      {
         OrbmentModule.getInstance().selectInlay(this.m_id);
      }
      
      public function onMouseOut(param1:MouseEvent) : void
      {
         OrbmentModule.getInstance().unSelectInlay(this.m_id);
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
   }
}

