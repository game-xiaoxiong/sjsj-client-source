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
   
   public class OneStoneItem
   {
      
      private var m_content:MovieClip;
      
      private var m_textStoneLevel:F_label;
      
      private var m_textStoneName:F_label;
      
      private var m_textCurrentCount:F_label;
      
      private var m_stoneType:ResetBitmap;
      
      private var m_btnSelectBar:F_button;
      
      private var m_mcMask:MovieClip;
      
      private var m_mcNew:MovieClip;
      
      private var m_id:int;
      
      public function OneStoneItem(param1:MovieClip)
      {
         super();
         m_content = param1;
         initName();
      }
      
      private function initName() : void
      {
         m_content.mouseEnabled = false;
         m_textStoneLevel = new F_label(m_content["fla_textStoneLevel"] as TextField);
         m_textStoneName = new F_label(m_content["fla_textStoneName"] as TextField);
         m_textCurrentCount = new F_label(m_content["fla_textCurrentCount"] as TextField);
         m_mcMask = m_content["fla_mcMask"] as MovieClip;
         m_mcMask.mouseEnabled = false;
         m_mcMask.mouseChildren = false;
         m_mcMask.visible = false;
         m_mcNew = m_content["fla_mcNew"] as MovieClip;
         m_mcNew.mouseEnabled = false;
         m_mcNew.mouseChildren = false;
         m_mcNew.visible = false;
         m_stoneType = new ResetBitmap();
         SWFUtils.replaceDisplayObject(m_content["fla_mcStoneType"] as MovieClip,m_stoneType);
         m_btnSelectBar = new F_button(m_content["fla_btnSelectBar"] as SimpleButton);
         m_btnSelectBar.addEventListener("click",onClick);
      }
      
      public function resetData(param1:int, param2:int, param3:int) : void
      {
         var _loc6_:OneOrbmentStone = null;
         m_id = param1;
         var _loc4_:OneOrbmentSynth = OrbmentConfig.getInstance().getOrbmentSynthById(this.m_id);
         if(_loc4_ && _loc4_.isNew)
         {
            m_mcNew.visible = true;
         }
         else
         {
            m_mcNew.visible = false;
         }
         var _loc5_:PropBaseData = GameData.g_propList.getProp(param2);
         if(_loc5_)
         {
            this.visible = true;
            _loc6_ = OrbmentConfig.getInstance().getStoneById(param2);
            this.m_stoneType.getBitmapDataByStr(OrbmentModule.STONE_NAME[_loc6_.color - 1]);
            this.m_textStoneName.text = _loc5_.name;
            this.m_textStoneLevel.text = _loc6_.level.toString();
            m_textCurrentCount.text = OrbmentModule.getInstance().getItemNum(param2).toString();
            if(OrbmentModule.getInstance().panelData.synthSelected == param1)
            {
               this.m_btnSelectBar.selected = true;
            }
            else
            {
               this.m_btnSelectBar.selected = false;
            }
            if(OrbmentModule.getInstance().checkCanSynth(this.m_id) == 0)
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
         var _loc2_:OneOrbmentSynth = OrbmentConfig.getInstance().getOrbmentSynthById(this.m_id);
         if(_loc2_)
         {
            _loc2_.isNew = false;
         }
         OrbmentModule.getInstance().selectSynth(this.m_id);
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
   }
}

