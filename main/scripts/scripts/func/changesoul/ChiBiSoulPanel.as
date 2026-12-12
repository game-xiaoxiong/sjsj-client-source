package func.changesoul
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.text.TextField;
   
   public class ChiBiSoulPanel extends Sprite
   {
      
      private var m_content:MovieClip;
      
      private var m_soulList:Vector.<ChangeSoulItem>;
      
      private var m_curTime:Number;
      
      private var m_deltaTime:Number;
      
      private var m_txtOpenSoulSkill:TextField;
      
      public function ChiBiSoulPanel()
      {
         super();
         initPanel();
      }
      
      private function initPanel() : void
      {
         var _loc1_:int = 0;
         m_content = Global.g_ResourcesManager.getResForDisObj("SJ_ChangeSoul_MC") as MovieClip;
         this.addChild(m_content);
         m_soulList = new Vector.<ChangeSoulItem>();
         m_soulList.length = 5;
         _loc1_ = 1;
         while(_loc1_ <= 4)
         {
            m_soulList[_loc1_] = new ChangeSoulItem(m_content["fla_mcSoulItem" + _loc1_],_loc1_,false);
            _loc1_++;
         }
         m_txtOpenSoulSkill = m_content["fla_txtOpenSoulSkillPanel"];
         m_txtOpenSoulSkill.visible = false;
      }
      
      public function setSoul(param1:int, param2:String = "", param3:Boolean = false) : void
      {
         m_soulList[param1].setSoul(param2);
         m_soulList[param1].setGrey(param3);
      }
      
      public function updateHpBar(param1:int, param2:int) : void
      {
         m_soulList[param1].setHP(param2);
      }
      
      public function setEnable(param1:Boolean) : void
      {
         this.visible = param1;
      }
   }
}

